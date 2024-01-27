From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager not started after boot despite "enabled, preset enabled"
Date: Sat, 27 Jan 2024 09:39:00 +0000
Message-ID: <284205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284205
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NetworkManager is no longer started on boot when tracking unstable; works fine when downgrading to 23.11.

Starting via `systemctl start NetworkManager` works without issues.

### Expected behavior

NetworkManager is started when signing in.

### Additional context

```
○ NetworkManager.service - Network Manager
     Loaded: loaded (/etc/systemd/system/NetworkManager.service; enabled; preset: enabled)
    Drop-In: /nix/store/zwfhh77pyp5msnffnipyypyxhk6b0px6-system-units/NetworkManager.service.d
             └─NetworkManager-ovs.conf, overrides.conf
     Active: inactive (dead)
       Docs: man:NetworkManager(8)
```

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284205
