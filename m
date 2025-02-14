From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: 0.9 -> 1.0rc1
Date: Fri, 14 Feb 2025 08:12:45 +0000
Message-ID: <381881.rc1955718040@nixpkgs.nixlore.dev>
In-Reply-To: <381881.rc1955711854@nixpkgs.nixlore.dev>
References: <381881@nixpkgs.nixlore.dev> <381881.rc1955711854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381881#discussion_r1955718040
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
> @@ -14,13 +14,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "openrgb";
> -  version = "0.9";
> +  version = "0.9-unstable-2025-02-13";

PS : Besides needing the new version.
I've been asked about it a lot too.
