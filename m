From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] twitch-hls-client: init at 1.3.13
Date: Wed, 18 Dec 2024 05:24:23 +0000
Message-ID: <365656.rc1889634077@nixpkgs.nixlore.dev>
In-Reply-To: <365656.rc1888800628@nixpkgs.nixlore.dev>
References: <365656@nixpkgs.nixlore.dev> <365656.rc1888800628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365656#discussion_r1889634077
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twitch-hls-client/package.nix b/pkgs/by-name/tw/twitch-hls-client/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-ja2pFmJNFfNMaNlkgvfxCFYyuVup6CgIEhnbzyk/kro=";
> +  };
> +
> +  cargoHash = "sha256-XL/LSEhWZB7p9wgisKcGWDknEvNNFje5WLQazS1730o=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];

sor, maybe there.is my mistake. 
i agree with your opinion.
And the above part of 
（if software maintainer already pakcing there package,should it still contain in nixpkgs）just one of my question (i was younger.in packing), about which package should be contains in nixpkgs , not a comment on your package
