From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numpy-financial: init at 1.0.0
Date: Tue, 25 Mar 2025 20:14:40 +0000
Message-ID: <393149.rc2012869576@nixpkgs.nixlore.dev>
In-Reply-To: <393149.rc2012853147@nixpkgs.nixlore.dev>
References: <393149@nixpkgs.nixlore.dev> <393149.rc2012853147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393149#discussion_r2012869576
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy-financial/default.nix b/pkgs/development/python-modules/numpy-financial/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "numpy_financial" ];
> +
> +  meta = {
> +    homepage = "https://numpy.org/numpy-financial/";
> +    changelog = "https://github.com/numpy/numpy-financial/releases/tag/v${version}";
> +    description = "A collection of elementary financial functions";

Done
