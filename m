From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Tue, 03 Jun 2025 19:59:17 +0000
Message-ID: <413357.rc2124811178@nixpkgs.nixlore.dev>
In-Reply-To: <413357.patch.b33e2df22a19@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev> <413357.patch.b33e2df22a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#discussion_r2124811178
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    repo = "packet";
> +    tag = finalAttrs.version;
> +    hash = "sha256-Bk2J38NNrfixkYMveNQb9KkNG/pF3V9LgD1YGgmxg1c=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) src;
> +    hash = "sha256-ZoL8N407G7U5VQwDbQSgMv96mSHAeytL6qJ1iR9LvkM=";

This has most probably also has to be changed.
