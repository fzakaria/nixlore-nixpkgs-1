From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portfolio_rs: init at 0.6.0
Date: Sat, 05 Jul 2025 15:24:27 +0000
Message-ID: <422709.rc2187372836@nixpkgs.nixlore.dev>
In-Reply-To: <422709.rc2187336392@nixpkgs.nixlore.dev>
References: <422709@nixpkgs.nixlore.dev> <422709.rc2187336392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422709#discussion_r2187372836
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portfolio_rs/package.nix b/pkgs/by-name/po/portfolio_rs/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-YUSAgfO6b55FaPKWxwJgi0RTf2s+xO51sNaFZTKD+p4=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  doCheck = false;

I skipped the network-dependent tests, so there is no more need for `doCheck = false`

https://github.com/MarkusZoppelt/nixpkgs/blob/b0363c0923c24996810e9ad9cec504064ebf196f/pkgs/by-name/po/portfolio_rs/package.nix#L25-L32
