From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: fix missing strptime build error
Date: Fri, 03 Jan 2025 15:09:57 +0000
Message-ID: <370448.rc1901874258@nixpkgs.nixlore.dev>
In-Reply-To: <370448.patch.cf4c2086ac75@nixpkgs.nixlore.dev>
References: <370448@nixpkgs.nixlore.dev> <370448.patch.cf4c2086ac75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370448#discussion_r1901874258
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchurl,
> +  fetchpatch,

Probably not needed as you inlined the patch.
