From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] dev86: unstable-2022-07-19 -> unstable-2024-03-28
Date: Fri, 20 Dec 2024 08:36:42 +0000
Message-ID: <361439.rc1893633287@nixpkgs.nixlore.dev>
In-Reply-To: <361439.patch.6242332e2646@nixpkgs.nixlore.dev>
References: <361439@nixpkgs.nixlore.dev> <361439.patch.6242332e2646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361439#discussion_r1893633287
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dev86/package.nix b/pkgs/by-name/de/dev86/package.nix
> @@ -1,17 +1,18 @@
> [...]
> -, fetchFromGitHub
> +, fetchFromGitea
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "dev86";
> -  version = "unstable-2022-07-19";
> +  version = "0-unstable-2024-03-28";

Perhaps `0-unstable-*` isn't a good fit, given that upstream did have tags: https://codeberg.org/jbruchon/dev86/tags

Anyway, maybe now is a good time to switch to the new releases?  https://codeberg.org/jbruchon/dev86/releases
