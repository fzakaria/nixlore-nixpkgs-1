From: "sith-lord-vader" <sith-lord-vader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pymssql: init at 2.3.0
Date: Tue, 13 Aug 2024 13:24:19 +0000
Message-ID: <334385.rc1715288287@nixpkgs.nixlore.dev>
In-Reply-To: <334385.rc1715278767@nixpkgs.nixlore.dev>
References: <334385@nixpkgs.nixlore.dev> <334385.rc1715278767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334385#discussion_r1715288287
X-GitHub-Login: sith-lord-vader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  buildInputs = [
> +    freetds
> +    krb5
> +    openssl
> +  ];
> +
> +  dependencies = [ sqlparse ];

That was a mistake from my side. It is not required. I was trying to learn the proper nix way and ignored the fact it is not required. I have to create a new PR, right?
