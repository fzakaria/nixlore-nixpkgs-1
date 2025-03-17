From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] intel-compute-runtime: 24.52.32224.5 -> 25.09.32961.5
Date: Mon, 17 Mar 2025 14:14:30 +0000
Message-ID: <390376.rc1998832430@nixpkgs.nixlore.dev>
In-Reply-To: <390376.patch.585b79059bcf@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev> <390376.patch.585b79059bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376#discussion_r1998832430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-media-driver/package.nix b/pkgs/by-name/in/intel-media-driver/package.nix
> @@ -11,13 +11,14 @@
> [...]
>    pkgsi686Linux,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "intel-media-driver";
> -  version = "24.3.4";
> +  version = "25.1.3";

We only want to update to releases, so the latest version is https://github.com/intel/media-driver/releases/tag/intel-media-24.4.4
