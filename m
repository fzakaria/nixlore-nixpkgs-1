From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rana: init at 0.5.4
Date: Wed, 24 Jul 2024 12:42:50 +0000
Message-ID: <325911.rc1689725950@nixpkgs.nixlore.dev>
In-Reply-To: <325911.patch.0d6250a604ec@nixpkgs.nixlore.dev>
References: <325911@nixpkgs.nixlore.dev> <325911.patch.0d6250a604ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325911#discussion_r1689725950
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rana/package.nix b/pkgs/by-name/ra/rana/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "rana";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-NgbWRuwD+nfNbB6WRbDjUPJneysb85z5eqXmU31U6Mo=";
> +  };
> +
> +  cargoHash = "sha256-FMJisCR1bomswFHjIIu/24ywvQn1pv/7QHiEmaBV4a8=";
> +
> +  meta = with lib; {

Better to avoid `with lib`.
