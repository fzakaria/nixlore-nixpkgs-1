From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alsa-tools missing dependency (fuser)
Date: Sat, 11 Nov 2023 09:29:59 +0000
Message-ID: <266824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266824
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I use **hdajackretask** from _alsa-tools_ to reasign my laptop speakers to a certain pin layout. 
(I need to do this, because those speakers are not used at all by default, in this 4 speaker layout)

In order to do this, **hdajackretask** needs _**fuser**_ to perform this task. 
It seems not to be a dependency. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. install alsa-tools
2. run hdajackretask as root
3. reproduce this setup, see the tick in the box on the top, then click on apply

![Screenshot_20231111_101906](https://github.com/NixOS/nixpkgs/assets/6344099/60c10e32-7132-4330-b6c4-523ee8c673ba)


### Expected behavior
fuser is installed 

### Notify maintainers

@AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.0, NixOS, 23.05 (Stoat), 23.05.4662.34bdaaf1f0b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266824
