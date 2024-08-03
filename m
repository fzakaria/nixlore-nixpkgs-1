From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] febio: 3.6 -> 4.7; febio-studio: 1.6.1 -> 2.7
Date: Sat, 03 Aug 2024 16:46:52 +0000
Message-ID: <331864.rc1702840679@nixpkgs.nixlore.dev>
In-Reply-To: <331864.patch.64435f505fa3@nixpkgs.nixlore.dev>
References: <331864@nixpkgs.nixlore.dev> <331864.patch.64435f505fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331864#discussion_r1702840679
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/febio/package.nix b/pkgs/by-name/fe/febio/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  fetchFromGitHub,
> +  fetchpatch2,
> +  substituteAll,
> +  cmake,
> +  ninja,
> +  zlib,
> +  darwin,
> +  mklSupport ? true,

Tested with mklSupport off on x86_64-linux; builds.

I know it's in the previous version, but this _does_ make febio a mixed free/non-free derivation.
