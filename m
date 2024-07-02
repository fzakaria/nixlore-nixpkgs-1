From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre uses its own style instead of using adwaita / gnome
Date: Tue, 02 Jul 2024 15:53:32 +0000
Message-ID: <324082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324082
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Calibre uses its own style instead of using adwaita / gnome

### Steps To Reproduce

```  
 environment.sessionVariables = {
    CALIBRE_USE_SYSTEM_THEME = "true";
  };

 environment.systemPackages = with pkgs; [
    adwaita-qt
    calibre
    qgnomeplatform
 ];
```

![Screenshot from 2024-07-02 17-51-37](https://github.com/NixOS/nixpkgs/assets/23100970/429a2f48-3bf9-4669-96d2-17d53f6e69b0)


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
[nix@87a9f8f3b6a231:~] nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11pre646099.00d80d13810d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324082
