From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] widevine-cdm: add aarch64 support
Date: Tue, 05 Nov 2024 14:08:57 +0000
Message-ID: <343393.rc1829419223@nixpkgs.nixlore.dev>
In-Reply-To: <343393.rc1829409027@nixpkgs.nixlore.dev>
References: <343393@nixpkgs.nixlore.dev> <343393.rc1829409027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343393#discussion_r1829419223
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
> @@ -1,34 +1,92 @@
> [...]
> +  python3,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "widevine-cdm";
>    version = "4.10.2830.0";
> +  lacrosVersion = "120.0.6098.0";

It seems we might just have to look at the widevine installer repo from Asahi Linux, I cannot figure out where officially to find new versions.
