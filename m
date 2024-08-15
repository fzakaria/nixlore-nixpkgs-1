From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Veloren
Date: Thu, 15 Aug 2024 19:00:34 +0000
Message-ID: <334931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334931
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build `veloren` on any `system` after the Rust toolchain was updated to `1.80.0`
2. See failure with the `time` crate

### Build log

See [Hydra](https://hydra.nixos.org/build/269604964/nixlog/1).

### Additional context

* Tracked upstream: https://gitlab.com/veloren/veloren/-/issues/2005
* Broader issue tracked locally: #332957

### Notify maintainers

@rnhmjoj and myself

### Metadata

See [information available in Hydra](https://hydra.nixos.org/build/269604964).

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334931
