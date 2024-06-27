From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.12.6 -> 1.13.1
Date: Thu, 27 Jun 2024 22:11:55 +0000
Message-ID: <320941.rc1657869216@nixpkgs.nixlore.dev>
In-Reply-To: <320941.patch.dcf6e3f5d480@nixpkgs.nixlore.dev>
References: <320941@nixpkgs.nixlore.dev> <320941.patch.dcf6e3f5d480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320941#discussion_r1657869216
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
> @@ -59,7 +59,7 @@ buildNpmPackage rec {
>    inherit version src;
>  
>    sourceRoot = "${src.name}/packages/pyright";
> -  npmDepsHash = "sha256-ZFuCY2gveimFK5Hztj6k6PkeTpbR7XiyQyS5wPaNNts=";
> +  npmDepsHash = "sha256-wjwF1OlR9ohrl8gWW7ctVpeCq2Fu2m1XdHOEkXt7zjA=";
>  
>    postPatch = ''
>      chmod +w ../../

```suggestion
    chmod +w ../../
    mkdir ../../docstubs
    cp -r ${docstubs}/stubs ../../docstubs
```
