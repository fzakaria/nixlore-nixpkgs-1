From: "sith-lord-vader" <sith-lord-vader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pymssql: init at 2.3.0
Date: Tue, 13 Aug 2024 13:40:59 +0000
Message-ID: <334385.rc1715314981@nixpkgs.nixlore.dev>
In-Reply-To: <334385.rc1715308223@nixpkgs.nixlore.dev>
References: <334385@nixpkgs.nixlore.dev> <334385.rc1715308223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334385#discussion_r1715314981
X-GitHub-Login: sith-lord-vader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cython
> +    setuptools-scm
> +    tomli
> +  ];
> +
> +  buildInputs = [
> +    freetds
> +    krb5

Yes. I'll also explicitly inherit krb5 from pkgs
