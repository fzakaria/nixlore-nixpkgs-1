From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-source: build signal-sqlcipher from source
Date: Fri, 11 Apr 2025 15:20:08 +0000
Message-ID: <397816.rc2039753992@nixpkgs.nixlore.dev>
In-Reply-To: <397816.rc2038751426@nixpkgs.nixlore.dev>
References: <397816@nixpkgs.nixlore.dev> <397816.rc2038751426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397816#discussion_r2039753992
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-source/signal-sqlcipher.nix b/pkgs/by-name/si/signal-desktop-source/signal-sqlcipher.nix
> @@ -0,0 +1,74 @@
> [...]
> +    nodejs
> +    pnpm.configHook
> +    rustPlatform.cargoSetupHook
> +    cargo
> +    dump_syms
> +    python3
> +  ];
> +

Fixed
