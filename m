From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromaprint: add checks
Date: Thu, 13 Mar 2025 16:49:56 +0000
Message-ID: <389190.rc1993941062@nixpkgs.nixlore.dev>
In-Reply-To: <389190.patch.099162f6b57f@nixpkgs.nixlore.dev>
References: <389190@nixpkgs.nixlore.dev> <389190.patch.099162f6b57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389190#discussion_r1993941062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
> @@ -76,8 +77,30 @@ stdenv.mkDerivation (finalAttrs: {
>      tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
>    };
>  
> +  doCheck = true;
> +  checkPhase =
> +    let
> +      exampleAudio = fetchurl {
> +        # Sourced from https://archive.org/details/Dvorak_Symphony_9/01.Adagio-Allegro_Molto.mp3

```suggestion
```
