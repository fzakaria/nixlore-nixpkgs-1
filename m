From: "samvv" <samvv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: more Bazel versions
Date: Tue, 03 Sep 2024 12:49:29 +0000
Message-ID: <339241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339241
X-GitHub-Login: samvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

**Metadata**

* homepage URL: https://bazel.build/
* source URL: https://github.com/bazelbuild/bazel
* license: apache2
* platforms: linux, darwin

There are already the following Bazel versions present in nixpkgs:

 - 7.1.2
 - 5.4.1
 - 6.5.0

However, many times a piece of software requires a specific Bazel version. When building e.g. [skia](https://github.com/google/skia), [it requires] Bazel version 6.3.2.

I tried Bazelisk but any binary installed with the tool gives the classic:
```
Could not start dynamically linked executable: /home/samvv/.cache/bazelisk/downloads/sha256/794f58b5a5c28c4729f04db0bd1238eaf827105bb49946238b00f681a1da377c/bin/bazel
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
I'm new to Nix but I'm willing to put time and effort into making this happen.

[it requires]: https://github.com/google/skia/blob/7a3bbe2b7dc32d3bb99e38f9cdc4d64f2c4d7322/.bazelversion

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339241
