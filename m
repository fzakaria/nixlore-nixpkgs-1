From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Mon, 27 Jan 2025 10:23:40 +0000
Message-ID: <376386.rc1930292121@nixpkgs.nixlore.dev>
In-Reply-To: <376386.patch.d968ef32364c@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev> <376386.patch.d968ef32364c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1930292121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9454,6 +9456,8 @@ self: super: with self; {
>  
>    nunavut = callPackage ../development/python-modules/nunavut { };
>  
> +  nupd = callPackage ../development/python-modules/nupd { };

```suggestion
  nixpkgs-updaters-library = callPackage ../development/python-modules/nixpkgs-updaters-library { };
```
same here?
