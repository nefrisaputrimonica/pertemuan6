import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

void main() {
  runApp(MaterialApp(
    home: BookListScreen(),
  ));
}

class BookListScreen extends StatelessWidget {
  final List<Map<String, String>> books = [
    {'title': 'Algorithms to Live By', 'author': 'Brian Christian', 'description': 'Book about algorithms in daily life', 'file': 'assets/sample.pdf'},
    {'title': 'Programming for Dummies', 'author': 'Wallace Wang', 'description': 'Learn programming basics', 'file': 'assets/sample.pdf'},
    {'title': 'Streamlit for Data Science', 'author': 'Tyler Richards', 'description': 'Build data apps', 'file': 'assets/sample.pdf'},
    {'title': 'Clean Code', 'author': 'Robert C. Martin', 'description': 'Code quality best practices', 'file': 'assets/sample.pdf'},
    {'title': 'Flutter Cookbook', 'author': 'Google', 'description': 'Flutter examples', 'file': 'assets/sample.pdf'},
    {'title': 'Data Structures', 'author': 'Mark Allen Weiss', 'description': 'DSA concepts', 'file': 'assets/sample.pdf'},
    {'title': 'AI Basics', 'author': 'John McCarthy', 'description': 'Introduction to AI', 'file': 'assets/sample.pdf'},
    {'title': 'Machine Learning', 'author': 'Andrew Ng', 'description': 'ML concepts', 'file': 'assets/sample.pdf'},
    {'title': 'Cyber Security', 'author': 'Kevin Mitnick', 'description': 'Security basics', 'file': 'assets/sample.pdf'},
    {'title': 'Database Systems', 'author': 'Elmasri', 'description': 'DB concepts', 'file': 'assets/sample.pdf'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book List')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(books[index]['title']!),
            subtitle: Text(books[index]['author']!),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookDetailScreen(
                    title: books[index]['title']!,
                    author: books[index]['author']!,
                    description: books[index]['description']!,
                    file: books[index]['file']!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class BookDetailScreen extends StatelessWidget {
  final String title;
  final String author;
  final String description;
  final String file;

  BookDetailScreen({
    required this.title,
    required this.author,
    required this.description,
    required this.file,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: $title', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Author: $author', style: TextStyle(fontSize: 18)),
            SizedBox(height: 12),
            Text(description),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Back'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReadingBookFile(file: file),
                  ),
                );
              },
              child: Text('Read the book'),
            ),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatelessWidget {
  final String file;

  ReadingBookFile({required this.file});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Read Book')),
      body: PDFView(
        filePath: file,
      ),
    );
  }
}