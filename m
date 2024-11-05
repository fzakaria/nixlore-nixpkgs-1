From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Tue, 05 Nov 2024 10:48:49 +0000
Message-ID: <318552.rc1829138036@nixpkgs.nixlore.dev>
In-Reply-To: <318552.r2415274765@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.r2415274765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1829138036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3482,6 +3482,8 @@ with pkgs;
>  
>    dpt-rp1-py = callPackage ../tools/misc/dpt-rp1-py { };
>  
> +  doomsday-engine_3 = callPackage ../by-name/do/doomsday-engine/3.x.nix { };

```suggestion
  doomsday-engine_3 = callPackage ../by-name/do/doomsday-engine/3.nix { };
```
