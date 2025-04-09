From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.colcon-cargo: init at 0.1.3
Date: Wed, 09 Apr 2025 14:18:29 +0000
Message-ID: <397298.rc2035482670@nixpkgs.nixlore.dev>
In-Reply-To: <397298.patch.89834ea370e4@nixpkgs.nixlore.dev>
References: <397298@nixpkgs.nixlore.dev> <397298.patch.89834ea370e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397298#discussion_r2035482670
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-cargo/default.nix b/pkgs/development/python-modules/colcon-cargo/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "An extension for colcon-core to support Rust packages built with Cargo";
> +    homepage = "https://github.com/colcon/colcon-cargo";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ guelakais ]; # Add yourself if you're maintaining this
> +    platforms = lib.platforms.all;

I suspect you can remove this line as well:
https://github.com/NixOS/nixpkgs/blob/5099db4debb6ea7d6f12fd3f6d9fe2284b1ede81/pkgs/development/interpreters/python/mk-python-derivation.nix#L431
