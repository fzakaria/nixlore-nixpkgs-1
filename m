From: "xTrayambak" <xTrayambak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: nim-2-0
Date: Thu, 24 Oct 2024 10:37:50 +0000
Message-ID: <350913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350913
X-GitHub-Login: xTrayambak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

We currently package Nim 2.2.0 since [this](https://github.com/NixOS/nixpkgs/pull/346578) PR. However, there are some glaring problems with Nim 2.2.x for now:

- A lot of packages are outright broken due to changes to the type system (eg. [sigui](https://github.com/levovix0/sigui))
- A lot of packages that do end up compiling have issues, like [nimlsp](https://github.com/PMunch/nimlsp/issues/180) completely maxing out the CPU.

I think we should package Nim 2.0 as a separate package for some time as the Nim team irons out these problems, similar to how there are multiple versions of NodeJS in nixpkgs currently.

**Metadata**

* homepage URL: https://nim-lang.org
* source URL: https://github.com/nim-lang/Nim
* license: BSD
* platforms: Linux and Darwin

---
@ehmry @Eveeifyeve 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350913
