From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Thu, 12 Jun 2025 00:53:03 +0000
Message-ID: <415996.rc2141322639@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#discussion_r2141322639
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2021_13.nix b/pkgs/development/libraries/tbb/2021_13.nix
> @@ -0,0 +1,93 @@
> [...]
> +    "out"
> +    "dev"
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "oneapi-src";
> +    repo = "oneTBB";
> +    rev = "v${version}";

Both of these suggested changes are like this in the other TBB definitions. It might be worth updating all of them I guess but if so maybe would be worth doing in a separate commit at least.
