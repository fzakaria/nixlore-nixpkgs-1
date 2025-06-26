From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbake: init at 1.2.4
Date: Thu, 26 Jun 2025 16:32:50 +0000
Message-ID: <419994.rc2169458254@nixpkgs.nixlore.dev>
In-Reply-To: <419994.patch.ea5176f00894@nixpkgs.nixlore.dev>
References: <419994@nixpkgs.nixlore.dev> <419994.patch.ea5176f00894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419994#discussion_r2169458254
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbake/package.nix b/pkgs/by-name/mb/mbake/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    tomli
> +    typer
> +  ];
> +
> +  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "bake" ];
> +

add a versionCheckHook
