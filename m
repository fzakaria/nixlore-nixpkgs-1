From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.colcon-cargo: init at 0.1.3
Date: Wed, 09 Apr 2025 14:17:20 +0000
Message-ID: <397298.rc2035480314@nixpkgs.nixlore.dev>
In-Reply-To: <397298.patch.89834ea370e4@nixpkgs.nixlore.dev>
References: <397298@nixpkgs.nixlore.dev> <397298.patch.89834ea370e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397298#discussion_r2035480314
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-cargo/default.nix b/pkgs/development/python-modules/colcon-cargo/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "colcon_cargo"
> +  ];
> +
> +  meta = {
> +    description = "An extension for colcon-core to support Rust packages built with Cargo";
> +    homepage = "https://github.com/colcon/colcon-cargo";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ guelakais ]; # Add yourself if you're maintaining this

Superfluous comment
