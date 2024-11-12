From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .
Date: Tue, 12 Nov 2024 17:28:52 +0000
Message-ID: <354888.rc1838507951@nixpkgs.nixlore.dev>
In-Reply-To: <354888.patch.2ff84e25943d@nixpkgs.nixlore.dev>
References: <354888@nixpkgs.nixlore.dev> <354888.patch.2ff84e25943d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354888#discussion_r1838507951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
>        A kernel module for Realtek 8125 2.5G network cards.
>      '';
>      # r8125 has been integrated into the kernel as of v5.9.1
> -    broken = lib.versionAtLeast kernel.version "5.9.1";
> +    #broken = lib.versionAtLeast kernel.version "5.9.1";

What's up with this? If it is false, it should be removed
