From: "nmdaniil" <nmdaniil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Package_request:_=F0=9F=94=A5_Couchbase?=
Date: Thu, 20 Feb 2025 06:36:59 +0000
Message-ID: <383571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383571
X-GitHub-Login: nmdaniil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

**Couchbase** is a powerful NoSQL database that’s way easier to work with than MongoDB. 
It’s got a built-in SQL-like query language (N1QL), awesome documentation, and a super slick admin UI. 
Scaling is much simpler compared to Mongo, plus it has an in-memory data layer for crazy fast performance. It’s battle-tested too—handling 500K+ RPS in real-world workloads.

### Upstream homepage

https://www.couchbase.com

### Source URL

https://github.com/couchbase

### License

Apache 2.0

### Platforms

x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin

### Additional context

Would be amazing to have this package in nixpkgs—it’s a huge boost for modern development with such a promising database. Right now, we’re stuck running it in Docker, which isn’t ideal. Here’s the official Couchbase Docker image:
https://hub.docker.com/r/couchbase/server

![Image](https://github.com/user-attachments/assets/f79f5c7b-40c4-4956-9d60-6597bf114473)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383571
