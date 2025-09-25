From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odoorpc: init at 0.10.1
Date: Thu, 25 Sep 2025 12:10:56 +0000
Message-ID: <375506.rc2378875702@nixpkgs.nixlore.dev>
In-Reply-To: <375506.rc2243109826@nixpkgs.nixlore.dev>
References: <375506@nixpkgs.nixlore.dev> <375506.rc2243109826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375506#discussion_r2378875702
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/odoorpc/default.nix b/pkgs/development/python-modules/odoorpc/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-59txgRhZ6CWCamv3BVSGDDZ5Q1RDW7wC1TEsen/OD6M=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "odoorpc" ];
> +
> +  passthru.updateScript = nix-update-script { };

thanks; attended
