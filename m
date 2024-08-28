From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: wild
Date: Wed, 28 Aug 2024 12:33:45 +0000
Message-ID: <337924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337924
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

From the upstream readme:
> Wild is a linker with the goal of being very fast for iterative development.

For me, its primary use-case is to use it in development shells while working on C/C++/Rust projects. We could add `useWildLinker`, akin to `useGoldLinker` and `useMoldLinker`.

Packaging this probably would require collaboration with the upstream.

**Metadata**

* source URL: https://github.com/davidlattimore/wild
* license: `mit`, `asl20`
* platforms: `x86_64-linux`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337924
