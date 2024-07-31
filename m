From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nostui: init 0.1.0
Date: Wed, 31 Jul 2024 21:50:50 +0000
Message-ID: <328039.rc1699144409@nixpkgs.nixlore.dev>
In-Reply-To: <328039.rc1697672776@nixpkgs.nixlore.dev>
References: <328039@nixpkgs.nixlore.dev> <328039.rc1697672776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328039#discussion_r1699144409
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nostui/package.nix b/pkgs/by-name/no/nostui/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  cargoHash = "sha256-8ciA1FoGdnU+GWRcYJc8zU2FpUgGwTZSZynvAi1luYo=";
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  meta = with lib; {

Fixed in latest push.
