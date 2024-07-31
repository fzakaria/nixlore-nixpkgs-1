From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Wed, 31 Jul 2024 15:09:29 +0000
Message-ID: <323256.rc1698685593@nixpkgs.nixlore.dev>
In-Reply-To: <323256.rc1660006754@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev> <323256.rc1660006754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#discussion_r1698685593
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -1,27 +1,29 @@
>  { lib
>  , stdenv
>  , darwin
> -, fetchurl
> +, fetchurl, zstd
>  , makeWrapper
>  , pkg-config
> -, poppler_utils

The re-ordering was because both the package here and the upstream flake had different orders making them hard to diff, and *neither* order made any sense to me. Re-ordering them both grouping by type and then alphabetically brought some rhyme and reason to them. I'll look into `nixfmt`.
