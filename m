From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Thu, 22 Feb 2024 20:07:39 +0000
Message-ID: <287864.rc1499878706@nixpkgs.nixlore.dev>
In-Reply-To: <287864.patch.8c85a5534086@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev> <287864.patch.8c85a5534086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#discussion_r1499878706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    description = "Transpiles a superset of python to allow easy inline imports";
> +    homepage = "https://github.com/ioistired/import-expression-parser";
> +    license = with lib.licenses; [ mit psfl ];
> +    mainProgram = "import-expression";
> +    maintainers = with lib.maintainers; [ lychee ];
> +  };
> +}
> +

you have one new line to many here
