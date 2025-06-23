From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.fireworks-ai: 0.15.13 -> 0.17.16
Date: Mon, 23 Jun 2025 21:33:39 +0000
Message-ID: <416762.rc2162568771@nixpkgs.nixlore.dev>
In-Reply-To: <416762.rc2162447783@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev> <416762.rc2162447783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762#discussion_r2162568771
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto-rust-codec/default.nix b/pkgs/development/python-modules/betterproto-rust-codec/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "betterproto-rust-codec";
> +    rev = "v${version}";
> +    hash = "sha256-Q8oCk/VVe4Dcw6Z5PBFJBKRlsHgi6Jn+FWDqLH8BgYc=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit src;
> +    name = "${pname}-${version}-vendor";

That's a much nicer solution. Thanks.
