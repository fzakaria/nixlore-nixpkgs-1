From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Entire ente.io stack
Date: Fri, 01 Mar 2024 19:26:40 +0000
Message-ID: <292641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292641
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Today, ente.io opensourced their server, making their entire stack basically open source. https://ente.io/blog/open-sourcing-our-server/

Not sure how their desktop app is made but backend/server/Museum is written in Go and consists of a single binary.

If we'd like a module for it then Museum requires both object storage and PostgreSQL database. They officially support multiple providers including Minio which I guess would be preferred solution for keeping everything on a single machine. From what I understood - Museum doesn't support keeping photos on a regular fs.

- [x] backend https://github.com/NixOS/nixpkgs/pull/325659
- [x] module for backend https://github.com/NixOS/nixpkgs/pull/406847
- [x] web client https://github.com/NixOS/nixpkgs/pull/325824
- [x] desktop client https://github.com/NixOS/nixpkgs/pull/386162
- [x] cli https://github.com/NixOS/nixpkgs/pull/343618
- [x] ente auth https://github.com/NixOS/nixpkgs/pull/339059

**Metadata**

* homepage URL: https://ente.io/
* source URL: https://github.com/ente-io/ente
* license: agpl 3.0
* platforms: I guess everything that Go supports, at least for the server part.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292641
