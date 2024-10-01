From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Tue, 01 Oct 2024 13:33:31 +0000
Message-ID: <344866.rc1782834837@nixpkgs.nixlore.dev>
In-Reply-To: <344866.rc1779477304@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev> <344866.rc1779477304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#discussion_r1782834837
X-GitHub-Login: zupo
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

Agree on it being painful. A slight condolence is the fact that Elm packages are usually quite slow to release new updates. 

I tried porting to `buildNpmPackage` but got lost. I'd need some hand-holding to get it done.
