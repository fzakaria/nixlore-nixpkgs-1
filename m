From: "janbaudisch" <janbaudisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wiki-js: Fails to fetch online content
Date: Tue, 24 Oct 2023 14:35:15 +0000
Message-ID: <263153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263153
X-GitHub-Login: janbaudisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Wiki.js starts up fine, but after the initial installation it fails to fetch the locales and updates:

```
[MASTER] error: Syncing locales with Graph endpoint: [ FAILED ]
[MASTER] error: fetch failed
[MASTER] error: Fetching latest updates from Graph endpoint: [ FAILED ]
[MASTER] error: fetch failed
```

### Steps To Reproduce

Steps to reproduce the behavior:

1. Enable `services.wiki-js`
2. Install via install wizard

### Expected behavior

It should be able to fetch the online content.

### Notify maintainers

@Ma27

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05.20231021.5550a85`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05.3085.2ab91c8d65c0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263153
