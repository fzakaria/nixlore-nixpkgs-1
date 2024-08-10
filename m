From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbkb: patch time crate for Rust 1.80
Date: Sat, 10 Aug 2024 11:05:26 +0000
Message-ID: <333605.rc1712624779@nixpkgs.nixlore.dev>
In-Reply-To: <333605.patch.2d426e13972d@nixpkgs.nixlore.dev>
References: <333605@nixpkgs.nixlore.dev> <333605.patch.2d426e13972d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333605#discussion_r1712624779
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rsbkb/default.nix b/pkgs/tools/text/rsbkb/default.nix
> @@ -6,16 +6,19 @@
> [...]
> +    owner = "ProducerMatt";
>      repo = "rsbkb";
> -    rev = "release-${version}";
> -    hash = "sha256-c5+Q/y2tZfhXQIAs1W67/xfB+qz1Xn33tKXRGDAi3qs=";
> +    # rev = "release-${version}";
> +    rev = "823b35072d60d1526c5646bd850a39f056c3cfc7";
> +    hash = "sha256-tc0nOx8Z8ytH0AS9nOhk/0ejBEKcg0lUF289TL1iRHM=";
>    };

It may be better to keep the original `src` but add your diff to `cargoPatches`.
