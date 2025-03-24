From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 24 Mar 2025 15:25:27 +0000
Message-ID: <392710.rc2010407190@nixpkgs.nixlore.dev>
In-Reply-To: <392710.patch.ab82f5a51158@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.patch.ab82f5a51158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2010407190
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +(buildPgrxExtension.override {
> +  # Upstream only works with a fixed version of cargo-pgrx for each release,
> +  # so we're pinning it here to avoid future incompatibility.
> +  cargo-pgrx = cargo-pgrx_0_12_9;
> +  rustPlatform = rustPlatform';
> +})
> +  rec {
> +    inherit postgresql;

Why?
