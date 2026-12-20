// To parse this JSON data, do
//
//     final modelBooks = modelBooksFromJson(jsonString);

import 'dart:convert';
import 'package:flutter/material.dart';


List<ModelBooks> modelBooksFromJson(String str) => List<ModelBooks>.from(json.decode(str).map((x) => ModelBooks.fromJson(x)));

String modelBooksToJson(List<ModelBooks> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ModelBooks {
  int id;
  String title;
  String? isbn;
  int pageCount;
  List<String> authors;

  ModelBooks({
    required this.id,
    required this.title,
    required this.isbn,
    required this.pageCount,
    required this.authors,
  });

  factory ModelBooks.fromJson(Map<String, dynamic> json) => ModelBooks(
    id: json["id"],
    title: json["title"],
    isbn: json["isbn"],
    pageCount: json["pageCount"],
    authors: List<String>.from(json["authors"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "isbn": isbn,
    "pageCount": pageCount,
    "authors": List<dynamic>.from(authors.map((x) => x)),
  };
}

