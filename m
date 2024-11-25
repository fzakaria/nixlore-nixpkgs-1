From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should librocksdb.a include liburing.a?
Date: Mon, 25 Nov 2024 18:27:18 +0000
Message-ID: <359072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359072
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I have experienced a breakage when upgrading from `nixos-24.05` to `nixos-24.11-beta` with respect to `librocksdb.a` linking and `liburing` support. I have explained the issue in:

https://github.com/rust-rocksdb/rust-rocksdb/issues/952

which is the affected Rust's wrapper around rocksdb.

In a nutshell, I'm not sure about transitive C/C++ static library linking best practices, and who should take care of `-luring` and where. This might require some coordination between people who understand it better than me.

## Steps To Reproduce

It's a bit complicated, but I hope the issue referenced above explains it well.


## Notify maintainers

@adev @magenbluten 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359072
