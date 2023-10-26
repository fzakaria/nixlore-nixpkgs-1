From: "TheMenko" <TheMenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vesktop white screen
Date: Thu, 26 Oct 2023 14:36:12 +0000
Message-ID: <263603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263603
X-GitHub-Login: TheMenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Vesktop opens up to a white screen. It cannot update from tray to latest version. 
I tried completely removing config files from Vencord  but it doesn't change anything.
Running Vesktop with flag --disable-gpu makes the Vesktop stuck at loading

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Vesktop

### Expected behavior
Launching Vesktop should open up the app normally

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/29785008/81f29fe0-beee-42f7-8cec-5dc150c1f319)


### Additional context
Kernel: 6.5.7-xanmod1
Gpu: AMD (mesa 23.1.7)

### Notify maintainers
@getchoo 
@Scrumplex 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7-xanmod1, NixOS, 23.05 (Stoat), 23.05.4466.b3ddf9649fda`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, unstable"`
 - channels(menko): `"home-manager-23.05.tar.gz, nixpkgs-23.05"`
 - nixpkgs: `/home/menko/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263603
