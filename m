From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] railway-travel: init at 2.4.0
Date: Fri, 29 Mar 2024 16:10:46 +0000
Message-ID: <299999.rc1544656664@nixpkgs.nixlore.dev>
In-Reply-To: <299999.patch.a233581eaadd@nixpkgs.nixlore.dev>
References: <299999@nixpkgs.nixlore.dev> <299999.patch.a233581eaadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299999#discussion_r1544656664
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/railway-travel/package.nix b/pkgs/by-name/ra/railway-travel/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      gdk-pixbuf
> +      glib
> +      gtk4
> +      libadwaita
> +      pango
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security

Probably not enough here. Some `env.NIX_CFLAGS_COMPILE` might also be needed on darwin, I'll look into it tonight.
