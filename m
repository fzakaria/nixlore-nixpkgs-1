From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.net: cargoHash fix
Date: Sun, 27 Oct 2024 03:19:11 +0000
Message-ID: <351440.rc1817971701@nixpkgs.nixlore.dev>
In-Reply-To: <351440.patch.1cf05182d0c5@nixpkgs.nixlore.dev>
References: <351440@nixpkgs.nixlore.dev> <351440.patch.1cf05182d0c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351440#discussion_r1817971701
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/net.nix b/pkgs/shells/nushell/plugins/net.nix
> @@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-nKcB919M9FkDloulh9IusWYPhf8vlhUmKVs6Gd6w3Bw=";
>    };
>  
> -  cargoHash = "sha256-3FMalpgKYZ4xM2fHXTFOVu5I8yS06K1bDiKg4we7jF4=";
> +  cargoHash = "sha256-bsrpdQS0wA3T0jZTG476sSkMRngEAOjgr4wX7svyMP4=";

Changed because pname was changed https://github.com/nixos/nixpkgs/commit/a33965600a4d58ba10e4060fdcd86792e2047e3a
