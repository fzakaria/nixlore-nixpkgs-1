From: "gianmarcogg03" <gianmarcogg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PhotoPrism custom storagePath permissions
Date: Sun, 28 Jan 2024 15:45:10 +0000
Message-ID: <284552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284552
X-GitHub-Login: gianmarcogg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I set a custom `storagePath` and the log says it can't use it because of the permissions, but it won't work as root and the photoprism user and/or group do not exist.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure PhotoPrism with a custom storage path
2. Start the service

### Expected behavior
The proper user should exist so that I can set the right directory ownership.

### Screenshots
Part of the PhotoPrism configuration in the configuration.nix file

![image](https://github.com/NixOS/nixpkgs/assets/28053717/31f839dc-d6e8-4863-9907-b65e94ed0ee3)

Service status

![image](https://github.com/NixOS/nixpkgs/assets/28053717/407f11a0-4997-49a2-b888-e216de63655c)

### Notify maintainers
@BeneSim

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 23.11 (Tapir), 23.11.2413.32f63574c85f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284552
