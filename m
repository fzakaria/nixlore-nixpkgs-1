From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Thu, 27 Jun 2024 12:11:16 +0000
Message-ID: <318552.rc1657026306@nixpkgs.nixlore.dev>
In-Reply-To: <318552@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1657026306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3674,6 +3674,8 @@ with pkgs;
>  
>    dpt-rp1-py = callPackage ../tools/misc/dpt-rp1-py { };
>  
> +  doomsday-engine3 = callPackage ../by-name/do/doomsday-engine/3.x.nix { };

```suggestion
  doomsday-engine_3 = callPackage ../by-name/do/doomsday-engine/3.nix { };
```
