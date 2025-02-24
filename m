From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvazaar: Fix build on FreeBSD
Date: Mon, 24 Feb 2025 00:55:28 +0000
Message-ID: <384458.rc1966953252@nixpkgs.nixlore.dev>
In-Reply-To: <384458.rc1966951147@nixpkgs.nixlore.dev>
References: <384458@nixpkgs.nixlore.dev> <384458.rc1966951147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384458#discussion_r1966953252
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kv/kvazaar/package.nix b/pkgs/by-name/kv/kvazaar/package.nix
> @@ -1,6 +1,7 @@
>  {
>    lib,
>    stdenv,
> +  fetchpatch,

oops... I originally had this as a fetchpatch but had to switch to a substitution instead. I'll submit a PR momentarily.
