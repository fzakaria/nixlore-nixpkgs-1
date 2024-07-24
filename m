From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Wed, 24 Jul 2024 11:22:19 +0000
Message-ID: <294314.rc1689599216@nixpkgs.nixlore.dev>
In-Reply-To: <294314.patch.45131772f94c@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.patch.45131772f94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1689599216
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -105,11 +105,9 @@ stdenv.mkDerivation (finalAttrs: {
>        clevisZfsFallback
>        ;
>      clevisLuksSystemdStage1 = nixosTests.installer-systemd-stage-1.clevisLuks;
> -    clevisLuksFallbackSystemdStage1 =
> -      nixosTests.installer-systemd-stage-1.clevisLuksFallback;
> +    clevisLuksFallbackSystemdStage1 = nixosTests.installer-systemd-stage-1.clevisLuksFallback;

Why is the commit `clevis: nixfmt-rfc-style (without line limits)` not squashed with it's parent?
