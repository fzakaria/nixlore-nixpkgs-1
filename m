From: "Denommus" <Denommus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlmerlin-mlx: init at 0.9
Date: Fri, 03 Jan 2025 14:03:53 +0000
Message-ID: <370601.rc1901814604@nixpkgs.nixlore.dev>
In-Reply-To: <370601.rc1901798578@nixpkgs.nixlore.dev>
References: <370601@nixpkgs.nixlore.dev> <370601.rc1901798578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370601#discussion_r1901814604
X-GitHub-Login: Denommus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix b/pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Merlin support for MLX OCaml dialect";
> +    homepage = "https://github.com/ocaml-mlx/mlx";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.Denommus ];
> +  };

@momeemt done
