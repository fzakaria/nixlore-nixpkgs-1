From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.color-manager: init at 0-unstable-2024-11-15
Date: Mon, 16 Jun 2025 16:29:16 +0000
Message-ID: <368041.rc2150412471@nixpkgs.nixlore.dev>
In-Reply-To: <368041.patch.17101ad0914d@nixpkgs.nixlore.dev>
References: <368041@nixpkgs.nixlore.dev> <368041.patch.17101ad0914d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368041#discussion_r2150412471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2540,6 +2542,8 @@ self: super: with self; {
>  
>    colorzero = callPackage ../development/python-modules/colorzero { };
>  
> +  colormanager = callPackage ../development/python-modules/color-manager { };

```suggestion
  color-manager = callPackage ../development/python-modules/color-manager { };
```
