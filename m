From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Mon, 02 Jun 2025 12:48:57 +0000
Message-ID: <412863.rc2121059052@nixpkgs.nixlore.dev>
In-Reply-To: <412863.rc2121041016@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev> <412863.rc2121041016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#discussion_r2121059052
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  build-system = [ maturin ];
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    cargoSetupHook
> +    maturinBuildHook
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];

Changed in https://github.com/NixOS/nixpkgs/pull/412863/commits/de8144a7e356e0adfcae232d3a3bd25522e75ad1. Thanks.
