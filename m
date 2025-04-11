From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-source: build signal-sqlcipher from source
Date: Fri, 11 Apr 2025 03:43:43 +0000
Message-ID: <397816.rc2038751426@nixpkgs.nixlore.dev>
In-Reply-To: <397816.patch.21fbe41c6ac8@nixpkgs.nixlore.dev>
References: <397816@nixpkgs.nixlore.dev> <397816.patch.21fbe41c6ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397816#discussion_r2038751426
X-GitHub-Login: drupol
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

src is 99% of the time the attribute after version.
