From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-editor: 26.2.0 -> 28.0.0
Date: Mon, 30 Jun 2025 09:22:00 +0000
Message-ID: <413298.rc2174623390@nixpkgs.nixlore.dev>
In-Reply-To: <413298.patch.e5abc7460883@nixpkgs.nixlore.dev>
References: <413298@nixpkgs.nixlore.dev> <413298.patch.e5abc7460883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413298#discussion_r2174623390
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/basswood-av/default.nix b/pkgs/development/python-modules/basswood-av/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cython' = cython.overrideAttrs (oldAttrs: rec {
> +    version = "3.1.0";
> +    src = oldAttrs.src.override {
> +      tag = version;
> +      hash = "sha256-3/C0+ygGgNvw75ZN02Q70TLFa1U4jVgWQDG5FGWErTg=";
> +    };
> +  });
> +in

Please replace this with `cython_3_1`.
