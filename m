From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Wed, 20 Nov 2024 00:22:16 +0000
Message-ID: <357437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357437
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in #353096, this PR adds an `ssh-tpm-agent` module similar to/inspired by the [`yubikey-agent`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/security/yubikey-agent.nix) module.

I will keep the PR as a draft until we gather additional feedback!

P.S. This is my first module PR, and my second in total PR to nixpkgs. If I make some mistakes, feel free to point them out so I can learn from them!

##### Reviewed points

- [ ] module path fits the guidelines
- [ ] module tests, if any, succeed on ARCHITECTURE
- [ ] module tests, if any, are added to package `passthru.tests`
- [x] options have appropriate types
- [x] options have default
- [ ] options have example
- [x] options have descriptions
- [x] No unneeded package is added to `environment.systemPackages`
- [x] `meta.maintainers` is set
- [ ] module documentation is declared in `meta.doc`

##### Possible improvements

Tests need to be added using vTPM in VMs as per [stigtsp comment](https://github.com/NixOS/nixpkgs/issues/353096#issuecomment-2486467376).

##### Comments

Since the "first" programming language I learned was C++, I got used to writing out all of my `std::` to make clear where the functions were coming from. That is also why I usually avoid writing `with lib;` but if the consensus is to do it like that, I can implement it. 

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357437
base-commit: 1cbb18a94ad1c9066343b098edcbfd165f5fad1d
