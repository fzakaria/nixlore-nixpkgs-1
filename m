From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flawz: init at 0.2.0
Date: Sat, 25 May 2024 16:42:01 +0000
Message-ID: <312751.rc1614771180@nixpkgs.nixlore.dev>
In-Reply-To: <312751.rc1613664872@nixpkgs.nixlore.dev>
References: <312751@nixpkgs.nixlore.dev> <312751.rc1613664872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312751#discussion_r1614771180
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flawz/package.nix b/pkgs/by-name/fl/flawz/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-cMieoxyTk+B4UkT/GFemnouvtVlhukmtu5e9S7KjM0k=";
> +  };
> +
> +  cargoHash = "sha256-oz8jA2p2dHHryGbgAEtBPSxQSKQiLHbpfMFdo1LjWos=";
> +
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
> +
> +  buildInputs = [ openssl sqlite ];

>  just add broken = stdenv.isDarwin; # needing some apple_sdk packages to meta.

i dont have any way to test and see if it'll build on macOS or not, so I guess this's the only option for now (unless someone who have mac appears and offers help)
