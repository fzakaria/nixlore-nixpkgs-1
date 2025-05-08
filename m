From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylit: init at 0.8.0
Date: Thu, 08 May 2025 02:16:04 +0000
Message-ID: <404882.rc2078777299@nixpkgs.nixlore.dev>
In-Reply-To: <404882.patch.c8bfdac678fb@nixpkgs.nixlore.dev>
References: <404882@nixpkgs.nixlore.dev> <404882.patch.c8bfdac678fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404882#discussion_r2078777299
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylit/default.nix b/pkgs/development/python-modules/pylit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  build-system = [
> +    flit-core
> +  ];
> +
> +  pythonImportsCheck = [ "pylit" ];
> +

please add a pytestCheckHook
