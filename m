From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rrdtool: 1.8.0 -> 1.9.0
Date: Tue, 06 Aug 2024 13:21:15 +0000
Message-ID: <330953.rc1705529982@nixpkgs.nixlore.dev>
In-Reply-To: <330953.patch.06b591315759@nixpkgs.nixlore.dev>
References: <330953@nixpkgs.nixlore.dev> <330953.patch.06b591315759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330953#discussion_r1705529982
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rr/rrdtool/package.nix b/pkgs/by-name/rr/rrdtool/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      rev = "v${version}";
> +      hash = "sha256-CPbSu1mosNlfj2nqiNVH14a5C5njkfvJM8ix3X3aP8E=";
> +    };
> +
> +    # Fix darwin build
> +    patches = lib.optional stdenv.isDarwin (fetchpatch {
> +      url = "https://github.com/oetiker/rrdtool-1.x/pull/1262.patch";
> +      hash = "";

`hash` is missing
