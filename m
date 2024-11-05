From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clickhouse
Date: Tue, 05 Nov 2024 08:52:18 +0000
Message-ID: <353775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353775
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build clickhouse on aarch64

### Build log
```
CMake Error at cmake/cpu_features.cmake:72 (MESSAGE):
  The build machine does not satisfy the minimum CPU requirements, try to run
  cmake with -DNO_ARMV81_OR_HIGHER=1
Call Stack (most recent call first):
  CMakeLists.txt:257 (include)
```
https://gist.github.com/xanderio/3295dc10debe52f94044a480a6dcb2f7

### Additional context

This seems to be limited to aarch64.

### Notify maintainers

@orivej @mbalatsko

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353775
