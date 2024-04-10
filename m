From: "kreutzi" <kreutzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus broker errors "ignoring duplicate name"
Date: Wed, 10 Apr 2024 10:26:10 +0000
Message-ID: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078
X-GitHub-Login: kreutzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
journalctl -x -b -p 3 output gives dbus-broker-launch ignoring duplicate name errors 
example error: Apr 10 12:14:13 nixos dbus-broker-launch[1434]: Ignoring duplicate name 'org.kde.kscreen.osdService' in service file '/nix/store/kn72wm> 

### Steps To Reproduce
Steps to reproduce the behavior:
1. switch to unstable channel
2. enable flake
3. upgrading

### Expected behavior
no dbus-broker errors 

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/88722623/34df00d8-017c-4106-ba9b-c52b2082ca3c)



### Notify maintainers
@LDprg 


### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240408.4cba8b5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/450afzqlzzgw6wnyc3dwysf3i5yxyqkr-source`

```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303078
