From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlformat-mlx: init at 0.26.2.0
Date: Thu, 26 Dec 2024 10:08:43 +0000
Message-ID: <367235.rc1897815649@nixpkgs.nixlore.dev>
In-Reply-To: <367235.patch.b6b5cedf0f50@nixpkgs.nixlore.dev>
References: <367235@nixpkgs.nixlore.dev> <367235.patch.b6b5cedf0f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367235#discussion_r1897815649
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [
> +    cmdliner
> +    re
> +    odoc
> +    ocamlformat-mlx-lib
> +  ];
> +
> +  meta = {

Meta also seems to be the same as `ocamlformat-mlx-lib`
