From: "elsbrock" <elsbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: nbdkit
Date: Mon, 04 Dec 2023 20:21:59 +0000
Message-ID: <272120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272120
X-GitHub-Login: elsbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

nbdkit is an NBD server.  NBD — Network Block Device — is a protocol
for accessing Block Devices (hard disks and disk-like things) over a
Network.
The key features of nbdkit are:

- Multithreaded NBD server written in C with good performance.
- Minimal dependencies for the basic server.
- Liberal license (BSD) allows nbdkit to be linked to proprietary
- libraries or included in proprietary code.
- Well-documented, simple plugin API with a stable ABI guarantee.
- Lets you export “unconventional” block devices easily.
- You can write plugins in C/C++, Go, Lua, Perl, Python, OCaml, Ruby,
- Rust, shell script or Tcl.
- Filters can be stacked in front of plugins to transform the output.

**Metadata**

* homepage URL: https://gitlab.com/nbdkit/nbdkit
* source URL: https://gitlab.com/nbdkit/nbdkit
* license: Red Hat License (not sure what it is) https://gitlab.com/nbdkit/nbdkit/-/blob/32a9ee6650654469cd591a3ae26842c54f898392/LICENSE
* platforms: unix, linux, darwin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272120
