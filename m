From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymee: init at 2.2.0
Date: Fri, 26 Jul 2024 12:37:42 +0000
Message-ID: <326655.rc1693002209@nixpkgs.nixlore.dev>
In-Reply-To: <326655.patch.348bc2e4b54c@nixpkgs.nixlore.dev>
References: <326655@nixpkgs.nixlore.dev> <326655.patch.348bc2e4b54c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326655#discussion_r1693002209
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymee/default.nix b/pkgs/development/python-modules/pymee/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-4XKd0lZ6RAsG2zXjKMUeST6cNcg+SjT371gxLIhxkAA=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [ aiohttp websockets ];
> +
> +  pythonImportsCheck = [ "pymee" ];
> +

```suggestion

  # no tests
  doCheck = false;

```
Please disable tests explicitly.
