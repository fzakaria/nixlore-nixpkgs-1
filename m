From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Thu, 04 Apr 2024 17:42:33 +0000
Message-ID: <291913.rc1552147899@nixpkgs.nixlore.dev>
In-Reply-To: <291913.patch.476b8c276e2a@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.patch.476b8c276e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1552147899
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix
> @@ -7,16 +7,14 @@
> [...]
> -    # Automatically login as nixos.
> -    displayManager = {
> -      sddm.enable = true;
> -      autoLogin = {
> -        enable = true;
> -        user = "nixos";
> -      };
> +  services.xserver.desktopManager.plasma6.enable = true;

```suggestion
  services.desktopManager.plasma6.enable = true;
```
