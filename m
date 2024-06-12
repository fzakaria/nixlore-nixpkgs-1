From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Wed, 12 Jun 2024 01:14:21 +0000
Message-ID: <318552.rc1635655110@nixpkgs.nixlore.dev>
In-Reply-To: <318552.r2111705349@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.r2111705349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1635655110
X-GitHub-Login: getchoo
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
  doomsday-engine2 = callPackage ../by-name/do/doomsday-engine/2.x.nix { };
```
wouldn't the newer version be preferrable as the default over an older one?
