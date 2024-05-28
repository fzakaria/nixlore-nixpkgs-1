From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tensorboard: wrap package so it is runnable anywhere
Date: Tue, 28 May 2024 06:12:23 +0000
Message-ID: <315261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315261
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`pkgs.tensorboard` that user can run directly, like `nix run github:NixOS/nixpkgs/nixos-unstable#tensorboard -- --help`

We currently have `python3Packages.tensorboard` and `python3Packages.tensorflow`. The latter depends on the former, but remove its `$out/bin/tensorboard` to avoid environmental conflicts. I'm not sure how to wrap `tensorboard` to make it run directly. Should one wrap `python3Packages.tensorboard` directly with a python-env containing `python3Packages.tensorflow`, or wrap `python3Packages.tensorflow` overridden with something like `withTensorboardBin = true`?

Cc:
* `python3Packages.tensorboard` and `python3Packages.tensorflow` maintainers: @abbradar

**Metadata**

* homepage URL:
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315261
