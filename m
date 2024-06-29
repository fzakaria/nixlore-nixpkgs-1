From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.12.6 -> 1.13.1
Date: Sat, 29 Jun 2024 20:37:32 +0000
Message-ID: <320941.rc1659973655@nixpkgs.nixlore.dev>
In-Reply-To: <320941.rc1659754759@nixpkgs.nixlore.dev>
References: <320941@nixpkgs.nixlore.dev> <320941.rc1659754759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320941#discussion_r1659973655
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
> @@ -53,16 +55,49 @@ let
> [...]
>    sourceRoot = "${src.name}/packages/pyright";
> -  npmDepsHash = "sha256-ZFuCY2gveimFK5Hztj6k6PkeTpbR7XiyQyS5wPaNNts=";
> +  npmDepsHash = "sha256-wjwF1OlR9ohrl8gWW7ctVpeCq2Fu2m1XdHOEkXt7zjA=";
>  
>    postPatch = ''
>      chmod +w ../../
> +    mkdir ../../docstubs
> +    cp -r ${docstubs}/stubs ../../docstubs

Because I fear that the source of the link could get GCed...
