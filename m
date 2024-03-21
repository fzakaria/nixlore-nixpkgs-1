From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problems with package: clockify (four errors, details inside)
Date: Thu, 21 Mar 2024 17:03:36 +0000
Message-ID: <297769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297769
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Problem with package: clockify

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add package to /etc/nixos/configuration.conf
```
nixpkgs.config.permittedInsecurePackages = [
  "electron-24.8.6"
];
environment.systemPackages = with pkgs; [
    clockify
];
```  
2. sudo nixos-rebuild switch
3. Errors during start up

### Screenshots

![Screenshot from 2024-03-21 17-59-42](https://github.com/NixOS/nixpkgs/assets/23100970/cd94822b-c330-4f75-a17d-59a3835b005e)
![Screenshot from 2024-03-21 18-00-05](https://github.com/NixOS/nixpkgs/assets/23100970/68f27032-2e7c-4081-bf60-cfd47888b1d9)
![Screenshot from 2024-03-21 18-00-21](https://github.com/NixOS/nixpkgs/assets/23100970/3a638d68-3399-44cd-b8ea-db8af3eb0555)
![Screenshot from 2024-03-21 18-00-35](https://github.com/NixOS/nixpkgs/assets/23100970/6a74a3d8-60a1-4534-8392-b6d76d26855e)

### Notify maintainers

@WolfangAukang 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[kamilcynk@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre598982.b06025f1533a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297769
