From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 19 Mar 2025 00:11:03 +0000
Message-ID: <369283.rc2002184461@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.d976d61d9ed8@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.d976d61d9ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r2002184461
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/typst-packages.nix b/pkgs/by-name/ty/typst/typst-packages.nix
> @@ -0,0 +1,39 @@
> [...]
> +  callPackage,
> +}:
> +
> +lib.makeExtensible (
> +  final:
> +  lib.recurseIntoAttrs (
> +    lib.mapAttrs (
> +      name: packageSpec:

```suggestion
      name: versionSet:
      lib.mapAttrs (
        version: packageSpec:
```
