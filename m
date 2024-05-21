From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: fix desktop icon name
Date: Tue, 21 May 2024 20:22:20 +0000
Message-ID: <312920.rc1608909279@nixpkgs.nixlore.dev>
In-Reply-To: <312920.patch.d0b377f5ab88@nixpkgs.nixlore.dev>
References: <312920@nixpkgs.nixlore.dev> <312920.patch.d0b377f5ab88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312920#discussion_r1608909279
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -33,6 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>    sourceRoot = "frequest";
>  
> +  patches = [
> +    # TODO: Remove once a version a new version is delivered.

This is not phrased well. I also wouldn't use the `TODO` prefix. However it's still understandable what is the purpose of the comment, so I'll merge this if CI will be green before you'll push a fix.
