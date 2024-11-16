From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_lact_0.5.6_=E2=86=92_0.6.0?=
Date: Sat, 16 Nov 2024 13:47:34 +0000
Message-ID: <356467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356467
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lact 0.6.0 now added NVIDIA support! I tried to update the package myself, but failed after fiddling with it for 1h.
The `Cargo.lock` now contains two git dependencies, and I wasn't able to make them work with `importCargoLock` and a local lock file. ☹️

https://github.com/ilya-zlobintsev/LACT/blob/a26bcec80657144880bdf4e3556fe78e88ccfc4d/Cargo.lock#L1688-L1707

This is where I was at: https://github.com/pbek/nixcfg/blob/52e6cbf3caafea3d430d85de28de07d7286c3552/apps/lact

## Package Information

- Package name: lact
- Latest released version: 0.5.6
- Current version on the unstable channel: 0.5.6
- Current version on the stable/release channel: -

## Checklist

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

## Notify maintainers

@figsoda

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356467
