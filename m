From: "lo-tp" <lo-tp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgres did not work
Date: Fri, 13 Dec 2024 09:26:40 +0000
Message-ID: <364851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364851
X-GitHub-Login: lo-tp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`postgres` won't start in my terminal after installing it from nixpkgs.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install `postgresql_17` with nix.
2. Run `postgres` in the commandline.

## Expected behavior

It should run successfully without any issue rather than raising errors.

## Screenshots
![image](https://github.com/user-attachments/assets/d1947900-155c-42ab-ae1d-33ed63055bb5)

## Additional context

If I run it via absolute path, it works as expected.
![image](https://github.com/user-attachments/assets/8bdd9d10-a2b6-4eb7-83d0-07234154ae58)

This seems to be a regression of [postgres initdb doesn't work from command line on Nixos · Issue #23655 · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/issues/23655).

## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/w5fqkpwgg6q0iw7c5sd9nab8dq94wapk-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364851
