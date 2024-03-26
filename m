From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-user-dir man page missing XDG user dir names
Date: Tue, 26 Mar 2024 02:55:22 +0000
Message-ID: <299081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299081
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is the entire man page as shown on nixos-unstable:

```
XDG-USER-DIR(1)                                User Commands                                XDG-USER-DIR(1)

NAME
       xdg-user-dir - Find an XDG user dir

SYNOPSIS

       xdg-user-dir [NAME]

DESCRIPTION
       xdg-user-dir looks up the current path for one of the special XDG user dirs.

       This command expects the name of an XDG user dir as argument. The possible names are:

FILES
       The values are looked up in the user-dirs.dirs file. This file is created by the
       xdg-user-dirs-update utility.

ENVIRONMENT
       The XDG_CONFIG_HOME environment variable determines where the user-dirs.dirs file is located.

SEE ALSO
       xdg-user-dirs-update(1)

XDG                                                                                         XDG-USER-DIR(1)
```

After "The possible names are:" the list of names as shown for example [here](https://man.archlinux.org/man/xdg-user-dir.1.en) is missing.

### Steps to reproduce

`man xdg-user-dir`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre601756.44d0940ea560`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299081
