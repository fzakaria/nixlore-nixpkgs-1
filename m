From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-hop: init at 2.17.0
Date: Sun, 21 Sep 2025 12:05:25 +0000
Message-ID: <397937.rc2366200543@nixpkgs.nixlore.dev>
In-Reply-To: <397937.rc2366189231@nixpkgs.nixlore.dev>
References: <397937@nixpkgs.nixlore.dev> <397937.rc2366189231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397937#discussion_r2366200543
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-hop/package.nix b/pkgs/by-name/ap/apache-hop/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  glib,
> +}:
> +
> +let
> +  version = "2.14.0";
> +  swtPkg = swt.override { jdk = jdk; };
> +  swtLibDir = lib.getLib swtPkg + "/lib";
> +  glibLibDir = lib.getLib glib + "/lib";

Inlined `swtLibDir` and `glibLibDir` in https://github.com/NixOS/nixpkgs/compare/1d959f3159190dcece4ea7a3fa789943313ed20e..1aff28df6d2d3e0ab8932a027817f931cef468a1
