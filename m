From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Thu, 19 Jun 2025 19:09:55 +0000
Message-ID: <414281.rc2157537097@nixpkgs.nixlore.dev>
In-Reply-To: <414281.rc2138677825@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev> <414281.rc2138677825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#discussion_r2157537097
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/scfg/default.nix b/pkgs/development/ocaml-modules/scfg/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    cmdliner
> +    fmt
> +    fpath
> +    menhir
> +    menhirLib
> +    prelude
> +    sedlex
> +  ];

I don't believe this is correct. The package fails to build with this.
