From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 03 Jan 2025 18:31:57 +0000
Message-ID: <369283.rc1902058156@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1902058156
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/with-packages.nix b/pkgs/by-name/ty/typst/with-packages.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  callPackage,
> +  makeBinaryWrapper,
> +  buildTypstPackage,
> +  buildEnv,
> +  typstPackages,
> +}:

```suggestion
{
  lib,
  makeBinaryWrapper,
  buildEnv,
  typstPackages,
}:
```
Unused attributes.
