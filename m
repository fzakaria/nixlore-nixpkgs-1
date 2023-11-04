From: "Tiggax" <Tiggax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `blender-hip` Cycles doesn't recognize GPU
Date: Sat, 04 Nov 2023 02:13:35 +0000
Message-ID: <265371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265371
X-GitHub-Login: Tiggax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing `blender-hip` from `nixpkgs` installs blender, but it does not recognize the GPU for HIP Render Cycles in the Edit>Preferences>System>Cycles Render Devices

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `blender-hip`
2. Try to set up Render Cycles
3. It does not recognize the GPU

### Expected behavior
It should recognize the GPU for GPU rendering

### Additional context

Related NixOS(unofficial ) discord [forum](https://discord.com/channels/568306982717751326/1163556657767395338)

running blender in terminal outputs:
```
HIP hipInit: Invalid device
```
in the console, even tho the GPU is able to use HIP.
For the time i solved it by running the stable `blender-hip` from `23.05`.

### Notify maintainers

@cillianderoiste 
@veprbl 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(tiggax): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265371
