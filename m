From: "DrTeagle" <DrTeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Newest nixos-unstable commit slows down steam and proton on home-manager
Date: Sat, 28 Dec 2024 06:05:41 +0000
Message-ID: <368729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368729
X-GitHub-Login: DrTeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

the newest commit causes a massive slowdown on steam
## Steps To Reproduce

Steps to reproduce the behavior:

1. use flake.nix with this nixos-unstable as input and home-manager as an input
2. install any steam game(in this case deep rock galactic)
3. play and notice an extreme slowdown
4. ...

## Expected behavior
for the slowdown to not occur

## Screenshots

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@rycee (I am fairly certain it is a home-manager issue as it is only present on home-manager switch, also this only occurs when updating the nixpkgs input weird I know)
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368729
