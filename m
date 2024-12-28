From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Sat, 28 Dec 2024 20:04:55 +0000
Message-ID: <353086.rc1898983266@nixpkgs.nixlore.dev>
In-Reply-To: <353086.rc1832646222@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.rc1832646222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1898983266
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    setuptools
> +  ];
> +
> +  buildInputs = [
> +    sqlcipher
> +    openssl
> +  ];
> +

see below: pythonImportCheck done. pytestCheckHook not really feasible.
