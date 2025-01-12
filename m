From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-tools: 0.6 -> 1.0-unstable-2021-09-12
Date: Sun, 12 Jan 2025 04:54:58 +0000
Message-ID: <372840.rc1912367800@nixpkgs.nixlore.dev>
In-Reply-To: <372840.patch.623a417ee586@nixpkgs.nixlore.dev>
References: <372840@nixpkgs.nixlore.dev> <372840.patch.623a417ee586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372840#discussion_r1912367800
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msgpack-tools/package.nix b/pkgs/by-name/ms/msgpack-tools/package.nix
> @@ -3,49 +3,68 @@
> [...]
> -    url = "https://github.com/miloyip/rapidjson/archive/99ba17bd66a85ec64a2f322b68c2b9c3b77a4391.tar.gz";
> -    sha256 = "0jxgyy5n0lf9w36dycwwgz2wici4z9dnxlsn0z6m23zaa47g3wyw";
> +    url = "mirror://sourceforge/libb64/libb64-${libb64-version}.zip";
> +    hash = "sha256-IBBvC6lc/Zw1oTxxIGZD4/s+RlEt8+Lvsv2/hxFjFLI=";
>    };
> +  msgpack-tools-rev = "9b8dbcf74ac1ca3c8e02da57109f09758ee2eb7c";
> +in
> +stdenv.mkDerivation {

finalAttrs
