From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ace: 7.0.11 -> 8.0.4
Date: Sat, 05 Jul 2025 23:59:03 +0000
Message-ID: <420816.rc2187848926@nixpkgs.nixlore.dev>
In-Reply-To: <420816.patch.a98bd4f17694@nixpkgs.nixlore.dev>
References: <420816@nixpkgs.nixlore.dev> <420816.patch.a98bd4f17694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420816#discussion_r2187848926
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/ace/package.nix b/pkgs/by-name/ac/ace/package.nix
> @@ -2,18 +2,18 @@
>    lib,
>    stdenv,
>    fetchurl,
> -  pkg-config,
>    libtool,
> +  pkg-config,

Moving `pkg-config` attr around can be dropped from the diff.
