From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windowtolayer: init at 0-unstable-2025-01-26
Date: Thu, 13 Feb 2025 03:26:01 +0000
Message-ID: <381601.rc1953732749@nixpkgs.nixlore.dev>
In-Reply-To: <381601.rc1953631635@nixpkgs.nixlore.dev>
References: <381601@nixpkgs.nixlore.dev> <381601.rc1953631635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381601#discussion_r1953732749
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windowtolayer/package.nix b/pkgs/by-name/wi/windowtolayer/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  cargoHash = "sha256-XuSlbBLWUkPsA0DYC4qemvAGyynkkuznA5FGBKRmNso=";
> +  useFetchCargoVendor = true;
> +
> +  nativeBuildInputs = with python3Packages; [
> +    python
> +    rustfmt
> +  ];

I have changed it to `python3`.
