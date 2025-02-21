From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.datamodel-code-generator: init at 0.26.3
Date: Fri, 21 Feb 2025 00:59:53 +0000
Message-ID: <360048.rc1964587490@nixpkgs.nixlore.dev>
In-Reply-To: <360048.patch.925f4625cb67@nixpkgs.nixlore.dev>
References: <360048@nixpkgs.nixlore.dev> <360048.patch.925f4625cb67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360048#discussion_r1964587490
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  doCheck = true;
> +
> +  # Import check fails with ' ModuleNotFoundError: No module named 'genson.schema'
> +  # pythonImportsCheck = [ "genson" ];
> +
> +  passthru.updateScript = gitUpdater { };

nix-update-script { }; instead
