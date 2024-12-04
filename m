From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add missing man output for cgitrc to cgit package
Date: Wed, 04 Dec 2024 10:29:17 +0000
Message-ID: <361724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361724
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Seems that the man page for cgitrc included in the cgit package isn't defined as part of an output named man, which is why I'm guessing `man cgitrc` fails to find that man page on my system when the cgit package is installed.

## Steps To Reproduce

Steps to reproduce the behavior:

1.  Install cgit package.
2.  `man cgitrc`

## Expected behavior

man page is displayed.

## Metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20241203.55d15ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vqhkmj60457j8nrw9vb94ln40rkic1p6-source`
```

## Notify maintainers

@bjornfor @alyssais

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361724
