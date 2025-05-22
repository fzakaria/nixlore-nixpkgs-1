From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 22 May 2025 00:55:26 +0000
Message-ID: <406740.rc2101422214@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2101110085@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2101110085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101422214
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/json.nix b/pkgs/development/cuda-modules/db/json.nix
> @@ -0,0 +1,276 @@
> [...]
> +        )
> +        ++ [ null ]
> +      )
> +    else
> +      raw.release_product;
> +  releaseLabel =
> +    raw.release_label or (builtins.head (
> +      lib.match "^.*_([0-9]{1,2}(\\.[0-9]{1,3}){1,3})\\.json$" (builtins.baseNameOf path) # Forgive me Lord

> (e.g. YYYY MM).

Hmm
