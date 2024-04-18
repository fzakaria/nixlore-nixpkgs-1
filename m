From: "eriklovlie" <eriklovlie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libpng is missing static library
Date: Thu, 18 Apr 2024 06:51:01 +0000
Message-ID: <304996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304996
X-GitHub-Login: eriklovlie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The libpng package does not have the static library.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Add libpng to buildInputs
2. nix-shell
3. run: libpng-config --static --L_opts

### Expected behavior
The path printed should have static libraries, not only shared objects.

### Notify maintainers

@vcunat you are listed as the maintainer, is it possible to add the static libraries also?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304996
