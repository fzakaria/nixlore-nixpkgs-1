From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: steam-audio
Date: Sat, 02 Nov 2024 20:32:35 +0000
Message-ID: <353211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353211
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Steam audio is a professional audio SDK made by Valve for games.


**Metadata**

* homepage URL: https://valvesoftware.github.io/steam-audio/
* source URL: https://github.com/ValveSoftware/steam-audio
* license: Apache License 2.0
* platforms: Unix, Linux, MacOS, Android, iOS, Windows

It should be noted that this project has a rather interesting build system. In particular, the `core` directory is the only important one. Although it uses CMake, it has a particular set of build instructions you need to follow (unless we could package all the deps and just tell CMake where to find those maybe)? The full instructions are in `core/doc/build-instructions.rst`.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353211
