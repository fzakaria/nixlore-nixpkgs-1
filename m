From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: fix missing strptime build error
Date: Fri, 03 Jan 2025 15:53:14 +0000
Message-ID: <370448.rc1901925084@nixpkgs.nixlore.dev>
In-Reply-To: <370448.rc1901874258@nixpkgs.nixlore.dev>
References: <370448@nixpkgs.nixlore.dev> <370448.rc1901874258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370448#discussion_r1901925084
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchurl,
> +  fetchpatch,

Thx was left over from an earlier iteration when I'd originally written it with `fetchpatch` and then decided to add the patch file instead. Reverted back to the earlier `fetchpatch` version now.
