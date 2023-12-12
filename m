From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: betterbird graphic bug
Date: Tue, 12 Dec 2023 22:43:22 +0000
Message-ID: <273848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273848
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
betterbird in version 23.05 (betterbird version 102.15.1) worked but version 23.11 (betterbird version 115.4.2) not.
I have the graphic bug that my emails are not getting showed.... if i open it in email preview its not working, if i open it in a new tab its not working BUT if i open it in a new browser than its working and the mail is getting shown.
These but is also on the system of a friend of me who didnt used betterbird but thunderbird before.

### Steps To Reproduce
Steps to reproduce the behavior:
1. configured thunderbird
2. nix-shell -p betterbird
3. betterbird

Steps with working version:
1. configured thunderbird
2. nix run github:nixos/nixpkgs/nixos-23.05#betterbird --extra-experimental-features nix-command --extra-experimental-features flakes
3. betterbird

### Expected behavior
My E-Mails should get showed

### Screenshots
i get no error so it does not bring anything

### Additional context
Descriped in Description

### Notify maintainers
@SuperSandro2000 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.66, NixOS, 24.05 (Uakari), 24.05pre557885.666fc80e7b2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(xyz00777): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273848
