From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymssql: init at 2.3.0
Date: Tue, 13 Aug 2024 11:55:56 +0000
Message-ID: <334343.rc1715169328@nixpkgs.nixlore.dev>
In-Reply-To: <334343.rc1715161139@nixpkgs.nixlore.dev>
References: <334343@nixpkgs.nixlore.dev> <334343.rc1715161139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334343#discussion_r1715169328
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  buildInputs = [
> +    krb5
> +    openssl
> +    freetds
> +  ];
> +
> +  propagatedBuildInputs = [ sqlparse ];

Actually, that dependency isn't listed anywhere upstream.
