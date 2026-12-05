abstract class FileSystemItem {
  String get name;
  int get size;
  void display([int indent = 0]);
}

class FileItem implements FileSystemItem {
  @override
  final String name;
  final int _size;

  FileItem(this.name, this._size);

  @override
  int get size => _size;

  @override
  void display([int indent = 0]) {
    print('${' ' * indent}- $name ($size B)');
  }
}

class Folder implements FileSystemItem {
  @override
  final String name;
  final List<FileSystemItem> _children = [];

  Folder(this.name);

  void add(FileSystemItem item) => _children.add(item);
  void remove(FileSystemItem item) => _children.remove(item);

  @override
  int get size => _children.fold(0, (sum, c) => sum + c.size);

  @override
  void display([int indent = 0]) {
    print('${' ' * indent}+ $name ($size B)');
    for (final c in _children) {
      c.display(indent + 2);
    }
  }
}

void main() {
  final root = Folder('root');
  final docs = Folder('docs');
  final images = Folder('images');

  docs
    ..add(FileItem('resume.pdf', 1200))
    ..add(FileItem('notes.txt', 300));

  images
    ..add(FileItem('photo1.png', 5000))
    ..add(FileItem('photo2.png', 4500));

  root
    ..add(docs)
    ..add(images)
    ..add(FileItem('readme.md', 150));

  root.display();
  print('\nJami hajm: ${root.size} B');
}