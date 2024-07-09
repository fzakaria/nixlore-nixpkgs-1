From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.5779 -> 1.7.5919
Date: Tue, 09 Jul 2024 14:34:30 +0000
Message-ID: <324113.rc1670641681@nixpkgs.nixlore.dev>
In-Reply-To: <324113.rc1667382850@nixpkgs.nixlore.dev>
References: <324113@nixpkgs.nixlore.dev> <324113.rc1667382850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324113#discussion_r1670641681
X-GitHub-Login: SuperSandro2000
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

That refs/tags/ is not ambiguous, just using v${version} could also mean a branch.
