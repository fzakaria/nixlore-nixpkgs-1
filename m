From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Wed, 24 Jul 2024 11:19:21 +0000
Message-ID: <294314.rc1689595895@nixpkgs.nixlore.dev>
In-Reply-To: <294314.patch.45131772f94c@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.patch.45131772f94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1689595895
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -81,11 +81,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    maintainers = with maintainers; [ AndersonTorres ];
> +    description = "Automated Encryption Framework";
> +    longDescription = ''
> +      Clevis is a pluggable framework for automated decryption. It can be used
> +      to provide automated decryption of data or even automated unlocking of
> +      LUKS volumes.
> +    '';
> +    changelog = "https://github.com/latchset/clevis/releases/tag/v${finalAttrs.version}";

Nit: This `finalAttrs` change should be part of the `clevis: rework - finalAttrs` commit.
