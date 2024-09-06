From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreoffice-fresh (on aarch64-linux)
Date: Fri, 06 Sep 2024 01:01:37 +0000
Message-ID: <339942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339942
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
I wanted to build a new system closure for my pinebook-pro and noticed the build was not cached.

Steps to reproduce the behavior:
https://hydra.nixos.org/build/270716235

### Build log
https://hydra.nixos.org/build/270716235/nixlog/1

### Additional context
This problem specifically concerns the aarch64 architecture on linux.

### Notify maintainers
@7c6f434c 

### Metadata
Not really applicable, because it is a Hydra failure.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339942
