From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobile-broadband-provider-info: 20230416 -> 20240407
Date: Sun, 26 May 2024 13:09:07 +0000
Message-ID: <309371.rc1615197886@nixpkgs.nixlore.dev>
In-Reply-To: <309371.patch.18d0e327e7ad@nixpkgs.nixlore.dev>
References: <309371@nixpkgs.nixlore.dev> <309371.patch.18d0e327e7ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309371#discussion_r1615197886
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/mobile-broadband-provider-info/default.nix b/pkgs/data/misc/mobile-broadband-provider-info/default.nix
> @@ -1,17 +1,28 @@
> [...]
> +, stdenv
> +, fetchurl
> +, gnome
> +, libxslt
> +, libxml2
> +, meson
> +, ninja
> +, pkg-config

Also here. And since you are reformatting, might be a good idea to use the nixfmt-rfc-style.
