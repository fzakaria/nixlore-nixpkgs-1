From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.tblite
Date: Wed, 31 Jan 2024 14:37:14 +0000
Message-ID: <285286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285286
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
`nix-build -A python311Packages.tblite`

### Build log
https://hydra.nixos.org/build/247922670

Relevant lines from the build log:
```
Run-time dependency s-dftd3 found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency s-dftd3

config/meson.build:133:13: ERROR: Automatic wrap-based subproject downloading is disabled
```

### Additional context

`tblite` itself is okay but the python packages is looking for `s-dftd3`.

### Notify maintainers

CC @sheepforce 

### Metadata

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285286
