From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimb: explicit build against libsoup_3
Date: Wed, 16 Apr 2025 11:03:03 +0000
Message-ID: <399156.rc2046684276@nixpkgs.nixlore.dev>
In-Reply-To: <399156.patch.3a36d6284af8@nixpkgs.nixlore.dev>
References: <399156@nixpkgs.nixlore.dev> <399156.patch.3a36d6284af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399156#discussion_r2046684276
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimb-unwrapped/package.nix b/pkgs/by-name/vi/vimb-unwrapped/package.nix
> @@ -3,7 +3,6 @@
>    stdenv,
>    fetchFromGitHub,
>    pkg-config,
> -  libsoup_2_4,

`libsoup_3` is still an [explicit dependency](https://github.com/fanglingsu/vimb/blob/eade0be96e38674244866a25fcf90c7a08c48fe4/src/main.c#L26) so we generally prefer to include it explicitly, even though it is unlikely webkitgtk would stop propagating it.
