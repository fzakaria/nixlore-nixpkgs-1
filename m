From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmfdec: init at unstable
Date: Mon, 07 Jul 2025 04:08:14 +0000
Message-ID: <423079.rc2188922935@nixpkgs.nixlore.dev>
In-Reply-To: <423079.rc2188913684@nixpkgs.nixlore.dev>
References: <423079@nixpkgs.nixlore.dev> <423079.rc2188913684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423079#discussion_r2188922935
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmfdec/package.nix b/pkgs/by-name/bm/bmfdec/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bmfdec";
> +  version = "unstable-2023-04-16";

Changed in dc611fa3b1375252b2354023e794077f8b314600
