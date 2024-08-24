From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sat, 24 Aug 2024 09:24:19 +0000
Message-ID: <264126.rc1729863608@nixpkgs.nixlore.dev>
In-Reply-To: <264126.patch.466e1f81d82f@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev> <264126.patch.466e1f81d82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#discussion_r1729863608
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -73,6 +74,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/gap-system/gap/commit/c786e229413a44b7462196716b99ae9bb0071f4c.patch";
> +      hash = "sha256-g3jrEMSavHAUKlHoPqWmOw49hWHU+29SA788Klnr0Uw=";
> +    })
> +

```suggestion
```
