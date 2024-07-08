From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.5779 -> 1.7.5919
Date: Mon, 08 Jul 2024 15:37:28 +0000
Message-ID: <324113.rc1668871351@nixpkgs.nixlore.dev>
In-Reply-To: <324113.rc1667382850@nixpkgs.nixlore.dev>
References: <324113@nixpkgs.nixlore.dev> <324113.rc1667382850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324113#discussion_r1668871351
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/linux.nix b/pkgs/by-name/pc/pcsx2/linux.nix
> @@ -55,23 +54,12 @@ llvmPackages_17.stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "PCSX2";
>      repo = "pcsx2";
> -    fetchSubmodules = true;
>      rev = "v${finalAttrs.version}";

What is the meaningful difference of adding `refs/tags/` here? (Since `v${version}` works.)
