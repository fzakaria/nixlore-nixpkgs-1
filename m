From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Wed, 24 Jul 2024 14:03:27 +0000
Message-ID: <294314.rc1689881425@nixpkgs.nixlore.dev>
In-Reply-To: <294314.rc1689599216@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.rc1689599216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1689881425
X-GitHub-Login: AndersonTorres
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

A mental slip.
