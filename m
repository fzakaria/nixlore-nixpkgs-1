From: "Booklordofthedings" <Booklordofthedings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Beef
Date: Mon, 23 Sep 2024 23:17:40 +0000
Message-ID: <344087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344087
X-GitHub-Login: Booklordofthedings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Beef is a programming language with a C# inspired syntax, but fully statically compiled and with manual memory management.
The package would contain BeefBuild (the compiler) aswell as the Beef corelib and the other libraries that are distributed with beef itself.

I would be willing to work on this myself, however I am new to nix so I have some questions regarding how things should be handled.

Packaging example for .deb (https://code.booklordofthe.dev/Extern/Beef-Nightly/src/branch/main/.forgejo/workflows/build.yml)



Since Beef does not get official version updates very frequently, so most people just use the nightly.
However not being able to specify a specific version of BeefBuild would probably go against the reproduceability.
- So is there a way to model versioning/reproduceabilty of nightlies for nix without official version bumps ?

Beef by default comes with several libraries directly in its source repository such as its corelib and others (https://github.com/beefytech/Beef/tree/master/BeefLibs).
- Is it fine to include these in the Beef package or should they be moved to their own packages ?


**Metadata**

* homepage URL: https://www.beeflang.org/
* source URL: https://github.com/beefytech/Beef
* license: mit
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344087
