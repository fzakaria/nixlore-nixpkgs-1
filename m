From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Fri, 12 Jan 2024 20:50:06 +0000
Message-ID: <280501.rc1450912237@nixpkgs.nixlore.dev>
In-Reply-To: <280501.r1818966581@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.r1818966581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1450912237
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
> @@ -11,7 +11,7 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "samrewritten";
> -  version = "unstable-2023-05-23";
> +  version = "202008-unstable-2023-05-22";

This project uses `YYYYMM` tags, and puts `x.y` versions into its release descriptions… kind of upsetting :confused:.

But [nobody on repology uses the `x.y` versions](https://repology.org/project/samrewritten/versions), and Gentoo uses the `YYYYMM` tag number, so let's go with that.
