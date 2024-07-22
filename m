From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Mon, 22 Jul 2024 20:35:00 +0000
Message-ID: <328519.rc1687112053@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1687105325@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1687105325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1687112053
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/tsparser.nix b/pkgs/by-name/en/encore/tsparser.nix
> @@ -0,0 +1,76 @@
> [...]
> +    path = ./tsparser-Cargo.lock;
> +  };
> +in
> +  rustPlatform.buildRustPackage {
> +    pname = "tsparser-encore";
> +    version = version;
> +
> +    inherit src;

Ups
