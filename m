From: "mastermines1" <mastermines1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify-cli-linux. Tuple index out of range.
Date: Thu, 09 Jan 2025 00:55:30 +0000
Message-ID: <372260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372260
X-GitHub-Login: mastermines1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Spotify-cli-linux does not work as intended and always produces an error.

## Steps To Reproduce

Steps to reproduce the behavior:

1. nix run nixpkgs#spotify-cli-linux -- --pause 
2. Observe error

## Expected behavior

Spotify to be pause/played as well as skipped.

## Screenshots

![image](https://github.com/user-attachments/assets/cccca954-7250-4194-807a-a29a0c48ea4e)


## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20250104.8f3e1f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`

## Notify maintainers

@r-ryantm @Aleksanaa 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372260
