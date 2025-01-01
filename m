From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] givaro: fix gcc-14 /clang-19 builds
Date: Wed, 01 Jan 2025 14:16:43 +0000
Message-ID: <369897.rc1900406872@nixpkgs.nixlore.dev>
In-Reply-To: <369897.rc1900395062@nixpkgs.nixlore.dev>
References: <369897@nixpkgs.nixlore.dev> <369897.rc1900395062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369897#discussion_r1900406872
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/givaro/default.nix b/pkgs/development/libraries/givaro/default.nix
> @@ -31,6 +31,16 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/linbox-team/givaro/commit/a81d44b3b57c275bcb04ab00db79be02561deaa2.patch";
>        hash = "sha256-sSk+VWffoEjZRTJcHRISLHPyW6yuvI1u8knBOfxNUIE=";
>      })
> +    (fetchpatch {

thanks -- that was sloppy. I'll trim the patch to only include the fix.
