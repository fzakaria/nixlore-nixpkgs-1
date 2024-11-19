From: "LeaderbotX400" <LeaderbotX400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Bug]: Onedrive client fails to start
Date: Tue, 19 Nov 2024 22:01:12 +0000
Message-ID: <357408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357408
X-GitHub-Login: LeaderbotX400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`onedrive.service: Failed at step EXEC spawning /usr/bin/sleep: No such file or directory`

## Steps To Reproduce

Steps to reproduce the behavior:

1. `services.onedrive.enable = true;`
2. `systemctl enable --user onedrive`
3. `systemctl start --user onedrive`

## Expected behavior

Service should start normally

## Screenshots

![image](https://github.com/user-attachments/assets/b84c0a4f-81cb-4370-8294-2ebe958928db)

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8, NixOS, 25.05 (Warbler), 25.05.20241115.5e4fbfb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`

Is actually nix 24.11 unstable.

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357408
