From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadcn: fix build error
Date: Fri, 01 Nov 2024 10:30:51 +0000
Message-ID: <352830.rc1825678249@nixpkgs.nixlore.dev>
In-Reply-To: <352830.patch.d808f09e2b2c@nixpkgs.nixlore.dev>
References: <352830@nixpkgs.nixlore.dev> <352830.patch.d808f09e2b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352830#discussion_r1825678249
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadcn/package.nix b/pkgs/by-name/sh/shadcn/package.nix
> @@ -20,15 +20,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>        pname
>        version
>        src
> -      pnpmWorkspace
> +      pnpmWorkspaces
>        ;
> -    hash = "sha256-OcoZfbB04CFHpAM/fW3IhIMXtas6x8H3+lvk7nTN8Tg=";
> +    hash = "sha256-/80LJm65ZRqyfhsNqGl83bsI2wjgVkvrA6Ij4v8rtoQ=";

I'm not sure why the hash had to change; perhaps someone can throw some light on this.
