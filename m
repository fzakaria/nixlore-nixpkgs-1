From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-service: init at 0.1.13
Date: Sun, 21 Sep 2025 23:15:12 +0000
Message-ID: <418703.rc2366435569@nixpkgs.nixlore.dev>
In-Reply-To: <418703.patch.1b76439b99dc@nixpkgs.nixlore.dev>
References: <418703@nixpkgs.nixlore.dev> <418703.patch.1b76439b99dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418703#discussion_r2366435569
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-service/package.nix b/pkgs/by-name/st/stremio-service/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +  ];
> +  buildInputs = [
> +    openssl
> +    gtk3.dev
> +    glib
> +  ];
> +
> +  useFetchCargoVendor = true;

this line should be removed. it's now by default and causes warnings when set manually
