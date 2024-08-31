From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragmap: init at 1.3.0
Date: Sat, 31 Aug 2024 18:44:26 +0000
Message-ID: <309006.rc1739903494@nixpkgs.nixlore.dev>
In-Reply-To: <309006.patch.c35f615aea0c@nixpkgs.nixlore.dev>
References: <309006@nixpkgs.nixlore.dev> <309006.patch.c35f615aea0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309006#discussion_r1739903494
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  boost,
> +  cmake,
> +  gtest,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "DRAGMAP";

Why uppercase ?
