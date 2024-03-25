From: "Airradda" <Airradda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_termusic_0.7.11_=E2=86=92_0.9.0?=
Date: Mon, 25 Mar 2024 13:51:11 +0000
Message-ID: <298929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298929
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: termusic
- Latest released version: [0.9.0](https://github.com/tramhao/termusic/releases/tag/v0.9.0)

- Current version on the unstable channel: 0.7.11
- Current version on the stable/release channel: 0.7.11

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@devhell

-----
I attempted to update this package myself and create a PR, however, I'm getting an error when building the cargo dependency [stream-download](https://github.com/aschey/stream-download-rs) and doesn't appear to be any issues reported for building either it or termusic, so I am unsure how to proceed.

Cargo Error:
```
 348   │    Compiling stream-download v0.5.0
 349   │ error: couldn't read /build/termusic-0.9.0-vendor.tar.gz/stream-download/src/../README.md: No such file or directory (os error 2)
 350   │  --> /build/termusic-0.9.0-vendor.tar.gz/stream-download/src/lib.rs:6:10
 351   │   |
 352   │ 6 | #![doc = include_str!("../README.md")]
 353   │   |          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 354   │   |
 355   │   = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)
 356   │
 357   │    Compiling clap_derive v4.5.3
 358   │ error: could not compile `stream-download` (lib) due to 1 previous error
 359   │ warning: build failed, waiting for other jobs to finish...
```
-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298929
