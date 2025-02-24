From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvazaar: Fix build on FreeBSD
Date: Mon, 24 Feb 2025 00:47:59 +0000
Message-ID: <384458.rc1966951147@nixpkgs.nixlore.dev>
In-Reply-To: <384458.patch.cdd175caa067@nixpkgs.nixlore.dev>
References: <384458@nixpkgs.nixlore.dev> <384458.patch.cdd175caa067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384458#discussion_r1966951147
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kv/kvazaar/package.nix b/pkgs/by-name/kv/kvazaar/package.nix
> @@ -1,6 +1,7 @@
>  {
>    lib,
>    stdenv,
> +  fetchpatch,

Somehow missed this in my review
