From: "artemislena" <artemislena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.11-mkdocs-simple-hooks
Date: Mon, 22 Apr 2024 10:06:01 +0000
Message-ID: <305962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305962
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Enable `services.ntfy-sh` (e.g. use sth like https://codeberg.org/artemislena/nixos-server-configs/src/branch/main/http/apps/ntfy.nix) (tried on both unstable n unstable-small)
2. `nixos-rebuild switch`

### Build log

https://pad.artemislena.eu/code/#/2/code/view/nhDlUGw3cgwA7VxnPhAzbXEoWx0qHrKNl-B225ydTyk/present/

### Additional context

Seems somewhat similara https://github.com/NixOS/nixpkgs/issues/286480

### Notify maintainers

@arjan-s 

### Metadata


```console
root@rp64-alu:~/ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.81-hardened1, NixOS, 24.05 (Uakari), 24.05pre612742.66adc1e47f87`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305962
