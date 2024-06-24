From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azurite: init at 3.31.0
Date: Mon, 24 Jun 2024 16:46:38 +0000
Message-ID: <322187.rc1651335876@nixpkgs.nixlore.dev>
In-Reply-To: <322187.r2136295807@nixpkgs.nixlore.dev>
References: <322187@nixpkgs.nixlore.dev> <322187.r2136295807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322187#discussion_r1651335876
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azurite.nix b/pkgs/by-name/az/azurite.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-WT1eprN6SBnsfITCopybEHCuxrHvKEhdmVs7xL3cUi0=";
> +  };
> +
> +  npmDepsHash = "sha256-+ptjsz2MDIB/aqu4UxkBLCcehtamFdmswNUsHs23LuE=";
> +
> +  nativeBuildInputs = [ pkg-config python3 ];
> +  buildInputs = [ libsecret ];

Just curious, I can't find any reference to libsecret upstream. Do you happen to know whether this is strictly transitively dependeded on, and included by default in the ubuntu docker image?
