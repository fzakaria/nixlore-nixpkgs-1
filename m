From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Mon, 27 Jan 2025 10:23:23 +0000
Message-ID: <376386.rc1930291740@nixpkgs.nixlore.dev>
In-Reply-To: <376386.patch.d968ef32364c@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev> <376386.patch.d968ef32364c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1930291740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9108,6 +9108,8 @@ self: super: with self; {
>  
>    nbconvert = callPackage ../development/python-modules/nbconvert { };
>  
> +  nbdb = callPackage ../development/python-modules/nbdb { };

```suggestion
  nonbloat-db = callPackage ../development/python-modules/nonbloat-db { };
```
Shouldn't this be called liek this?
