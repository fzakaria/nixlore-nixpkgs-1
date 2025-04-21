From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretls: init at 3.8.1
Date: Mon, 21 Apr 2025 17:25:59 +0000
Message-ID: <393761.rc2052747113@nixpkgs.nixlore.dev>
In-Reply-To: <393761.rc2052324386@nixpkgs.nixlore.dev>
References: <393761@nixpkgs.nixlore.dev> <393761.rc2052324386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393761#discussion_r2052747113
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretls/package.nix b/pkgs/by-name/li/libretls/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  strictDeps = true;
> +
> +  # https://git.causal.agency/libretls/about/
> +  preConfigure = ''
> +    autoreconf -fi
> +  '';

@thiagokokada done
