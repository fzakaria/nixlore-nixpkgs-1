From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Envision is missing packages
Date: Sun, 24 Nov 2024 10:46:15 +0000
Message-ID: <358664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358664
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I've tried using [Envision](https://search.nixos.org/packages?channel=24.05&show=envision&from=0&size=50&sort=relevance&type=packages&query=envision) and wasn't able to proceed further due to missing packages warning. Same on unwrapped version, but with more missing packages

## Steps To Reproduce

Steps to reproduce the behavior:

1. $ nix-shell -p envision --run envision
2. Press "Build profile"
 
## Expected behavior

Generation of VR profile for Valve Index

## Screenshots

![image](https://github.com/user-attachments/assets/1d0dd7ce-4d5b-4105-a064-3859bb1345e4)

## Additional context

Hyprland + Framework 16 (tried both expansion card slots and direct connection to GPU)

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`

## Notify maintainers

@Pandapip1, @Scrumplex

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358664
