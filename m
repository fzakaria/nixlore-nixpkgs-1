From: "meirisoda" <meirisoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty 0.34.0 causing segfault on Hyprland (unstable)
Date: Tue, 16 Apr 2024 23:53:28 +0000
Message-ID: <304662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304662
X-GitHub-Login: meirisoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating my system, launching kitty results in:
` [1]    4976 segmentation fault (core dumped)  kitty`
Updated to kitty 0.34.0 #304261 

Also mentioned in PR above:
> This seems to be segfaulting on Hyprland for me. I don't know if I should open a bug report for this or not.

_Originally posted by @YaroKasear in https://github.com/NixOS/nixpkgs/issues/304261#issuecomment-2059652880_
            
**_Edit:_
I am using nixpkgs's Hyprland, which is v0.38.1**

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be on unstable branch. 
2. Update packages/flake.  
3. Launch kitty. 

### Expected behavior
kitty should launch. 

### Notify maintainers
@tex 
@rvolosatovs 
@Luflosi 
@adamcstephens 
@kashw2

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - host os: `Linux 6.8.6, NixOS, 24.05 (Uakari), 24.05.20240416.5672bc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3kwj19dbdfxnjbcns4hw307ylhz3wgrm-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304662
