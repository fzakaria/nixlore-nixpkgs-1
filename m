From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Wed, 10 Jan 2024 20:57:13 +0000
Message-ID: <280039.rc1447959580@nixpkgs.nixlore.dev>
In-Reply-To: <280039.r1814154002@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev> <280039.r1814154002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#discussion_r1447959580
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29806,6 +29806,8 @@ with pkgs;
>  
>    polytopes_db = callPackage ../data/misc/polytopes_db { };
>  
> +  poptracker = callPackage ../applications/misc/poptracker { };
> +

This should be removed and then the package should be moved to the `pkgs/by-name/so/some-package/package.nix` hierarchy as this is the preferred way to add new packages (:

```suggestion
```
