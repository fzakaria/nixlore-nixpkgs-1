From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rrdtool: 1.8.0 -> 1.9.0
Date: Tue, 06 Aug 2024 14:34:10 +0000
Message-ID: <330953.rc1705653676@nixpkgs.nixlore.dev>
In-Reply-To: <330953.rc1705646160@nixpkgs.nixlore.dev>
References: <330953@nixpkgs.nixlore.dev> <330953.rc1705646160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330953#discussion_r1705653676
X-GitHub-Login: fpletz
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
> +      hash = "sha256-aP0rmDlILn6VC8Tg7HpRXbxL9+KD/PRTbXnbQ7HgPEg=";

I don't think we have a policy here. The PR won't change as it has already been merged.
