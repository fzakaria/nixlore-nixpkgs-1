From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-messages: fix PIE hardening
Date: Sat, 11 Jan 2025 22:57:23 +0000
Message-ID: <372768.rc1912281709@nixpkgs.nixlore.dev>
In-Reply-To: <372768.patch.b01f28a84741@nixpkgs.nixlore.dev>
References: <372768@nixpkgs.nixlore.dev> <372768.patch.b01f28a84741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372768#discussion_r1912281709
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayatana-indicator-messages/package.nix b/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
> @@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "dev"
>    ] ++ lib.optionals withDocumentation [ "devdoc" ];
>  
> +  patches = [
> +    ./fix-pie.patch

Any reason to not just `fetchpatch` it?
