From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Sat, 28 Sep 2024 12:32:04 +0000
Message-ID: <344866.rc1779477304@nixpkgs.nixlore.dev>
In-Reply-To: <344866.patch.47c0dbd84e7a@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev> <344866.patch.47c0dbd84e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#discussion_r1779477304
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
> @@ -6,6 +6,20 @@ let
> [...]
> +            repo = "esbuild";
> +            rev = "v${version}";
> +            hash = "sha256-h/Vqwax4B4nehRP9TaYbdixAZdb1hx373dNxNHvDrtY=";
> +          };
> +          vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
> +        });
> +      }
> +    );

I wonder - did you try to just use esbuild that is already available in nixpkgs? I think this might not be that version sensitive.
