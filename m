From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxPackages_testing.ena
Date: Sat, 04 Jan 2025 23:38:49 +0000
Message-ID: <371004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371004
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

`nix build github:nixos/nixpkgs/master#linuxPackages_testing.ena`

## Additional context

upstream kernel api change: https://github.com/torvalds/linux/commit/61bf000

upstream module change: https://github.com/amzn/amzn-drivers/commit/33c628c 

nixpkgs bump: https://github.com/NixOS/nixpkgs/pull/371003

## Notify maintainers

@sielicki / @arianvp 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371004
