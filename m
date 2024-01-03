From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Apache Tika
Date: Wed, 03 Jan 2024 01:09:40 +0000
Message-ID: <278388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278388
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the project website:

> The Apache Tika™ toolkit detects and extracts metadata and text from over a thousand different file types (such as PPT, XLS, and PDF). All of these file types can be parsed through a single interface, making Tika useful for search engine indexing, content analysis, translation, and much more.

This is a Java application, so the package could be as simple as running a prebuilt file.

Packaging is convenient because then we can provide the server as a NixOS module.

This is an optional dependency to provide full text search for [oCIS](https://github.com/NixOS/nixpkgs/issues/230190).

**Metadata**

* homepage URL: https://tika.apache.org/
* source URL: https://github.com/apache/tika/
* license: Apache 2.0
* platforms: any

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278388
