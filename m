From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-advanced-masks: init at 1.1.0
Date: Fri, 21 Mar 2025 08:14:00 +0000
Message-ID: <391725.rc2007059564@nixpkgs.nixlore.dev>
In-Reply-To: <391725.patch.04174d953b1c@nixpkgs.nixlore.dev>
References: <391725@nixpkgs.nixlore.dev> <391725.patch.04174d953b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391725#discussion_r2007059564
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
> @@ -16,6 +16,8 @@
>  
>    obs-3d-effect = callPackage ./obs-3d-effect.nix { };
>  
> +  obs-advanced-masks = callPackage ./obs-advanced-masks { };

```suggestion
  obs-advanced-masks = callPackage ./obs-advanced-masks.nix { };
```
