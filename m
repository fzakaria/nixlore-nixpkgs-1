From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimb: explicit build against libsoup_3
Date: Wed, 16 Apr 2025 11:04:30 +0000
Message-ID: <399156.rc2046686229@nixpkgs.nixlore.dev>
In-Reply-To: <399156.rc2046684276@nixpkgs.nixlore.dev>
References: <399156@nixpkgs.nixlore.dev> <399156.rc2046684276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399156#discussion_r2046686229
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimb-unwrapped/package.nix b/pkgs/by-name/vi/vimb-unwrapped/package.nix
> @@ -3,7 +3,6 @@
>    stdenv,
>    fetchFromGitHub,
>    pkg-config,
> -  libsoup_2_4,

wait what? I am somewhat surprised this package ever worked then.... Fixing.
