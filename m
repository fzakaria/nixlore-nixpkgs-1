From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mlbdd: init at 0.7.2
Date: Tue, 24 Sep 2024 07:27:58 +0000
Message-ID: <344136.rc1772780778@nixpkgs.nixlore.dev>
In-Reply-To: <344136.patch.c0437071dda6@nixpkgs.nixlore.dev>
References: <344136@nixpkgs.nixlore.dev> <344136.patch.c0437071dda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344136#discussion_r1772780778
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mlbdd/default.nix b/pkgs/development/ocaml-modules/mlbdd/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-GRkaUL8LQDdQx9mPvlJIXatgRfen/zKt+nGLiH7Mfvs=";
> +  };
> +
> +  checkInputs = [ ounit ];
> +  nativeCheckInputs = [ ];
> +  buildInputs = [ ];
> +  nativeBuildInputs = [ ];
> +  propagatedBuildInputs = [ ];

Why include these empty lists?
