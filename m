From: "coastalwhite" <coastalwhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: python packages for Apache ADBC
Date: Mon, 13 May 2024 16:17:03 +0000
Message-ID: <311407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311407
X-GitHub-Login: coastalwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

ADBC aims to provide a minimal database client API standard, based on Arrow, for C, Go, and Java (with bindings for other languages). Applications code to this API standard (in much the same way as they would with JDBC or ODBC), but fetch result sets in Arrow format (e.g. via the [C Data Interface](https://arrow.apache.org/docs/format/CDataInterface.html)). They then link to an implementation of the standard: either directly to a vendor-supplied driver for a particular database, or to a driver manager that abstracts across multiple drivers. Drivers implement the standard using a database-specific API, such as Flight SQL.

Especially the python packages:
- [`adbc-driver-sqlite`](https://pypi.org/project/adbc-driver-sqlite)
- [`adbc-driver-manager`](https://pypi.org/project/adbc-driver-sqlite)

**Metadata**

* homepage URL: <https://arrow.apache.org/docs/format/ADBC.html>
* source URL: <https://github.com/apache/arrow-adbc>
* license: Apache-2.0
* platforms: unix, linux, darwin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311407
