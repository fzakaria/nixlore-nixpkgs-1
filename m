From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fgqcanvas: Init at 0.1
Date: Mon, 22 Apr 2024 23:11:15 +0000
Message-ID: <303714.rc1575450137@nixpkgs.nixlore.dev>
In-Reply-To: <303714.rc1573852481@nixpkgs.nixlore.dev>
References: <303714@nixpkgs.nixlore.dev> <303714.rc1573852481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303714#discussion_r1575450137
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fg/fgqcanvas/package.nix b/pkgs/by-name/fg/fgqcanvas/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +, lib
> +# Package dependencies
> +, qt5
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fgqcanvas";
> +  version = "unstable-11-02-2024";

Technically the current convention is `[last_upstream_tag]-unstable-YYYY-MM-DD` (ref: <https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming>), but admittedly a lot of packages still don't follow that convention and it's not very discoverable
