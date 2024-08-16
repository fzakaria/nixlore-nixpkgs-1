From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'nixos-rebuild edit' stopped working
Date: Fri, 16 Aug 2024 20:59:11 +0000
Message-ID: <335224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335224
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Used to work fine a few weeks ago, now it fails with an error that makes no sense, given neither `--file`, nor `--attr` are used.

### Steps To Reproduce
Steps to reproduce the behavior:
```console
$ sudo -i nixos-rebuild edit
error: '--file' and '--attr' are not supported with 'edit'
```

### Expected behavior
```console
$ nixos-rebuild --help | grep edit
     edit    Opens configuration.nix in the default editor.
```

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11pre655874.68c9ed8bbed9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335224
