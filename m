From: "tbleiker" <tbleiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: znapzend: add mailErrorSummaryTo
Date: Wed, 21 Feb 2024 08:03:01 +0000
Message-ID: <290382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290382
X-GitHub-Login: tbleiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can you add `mailErrorSummaryTo` as NixOS option to `znapzend`? 

The systemd file from znapzend itself allows to put such additional options in `/etc/default/znapzend`.

## Notify maintainers

@otwieracz

## Technical details

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 23.11 (Tapir), 23.11.4315.c68a9fc85c2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290382
