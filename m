From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omorfi: add upstream patch for python3.11 to fix build
Date: Wed, 15 Nov 2023 22:21:38 +0000
Message-ID: <267367.rc1394900965@nixpkgs.nixlore.dev>
In-Reply-To: <267367.rc1394846747@nixpkgs.nixlore.dev>
References: <267367@nixpkgs.nixlore.dev> <267367.rc1394846747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267367#discussion_r1394900965
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/omorfi/default.nix b/pkgs/development/libraries/omorfi/default.nix
> @@ -24,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-UoqdwNWCNOPX6u1YBlnXUcB/fmcvcy/HXbYciVrMBOY=";
>    };
>  
> +  patches = fetchpatch {

> Could you please add a comment explaining what the patch does and eventually when it needs to be removed?

thanks! i  just pushed a commit which i think satisfies your concerns.
