From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.docling-parse: init at 2.0.2
Date: Sun, 03 Nov 2024 02:25:53 +0000
Message-ID: <353183.rc1826889722@nixpkgs.nixlore.dev>
In-Reply-To: <353183.patch.44fc6841e9b6@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev> <353183.patch.44fc6841e9b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183#discussion_r1826889722
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  build-system = [
> +    cmake
> +    poetry-core
> +    pybind11
> +    pkg-config
> +  ];
> +
> +  CXXFLAGS = [

I think `env.NIX_CFLAGS_COMPILE` is better here.
