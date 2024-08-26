From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pymssql: init at 2.3.0
Date: Mon, 26 Aug 2024 21:51:44 +0000
Message-ID: <334385.rc1731865904@nixpkgs.nixlore.dev>
In-Reply-To: <334385.patch.22a4262a53cd@nixpkgs.nixlore.dev>
References: <334385@nixpkgs.nixlore.dev> <334385.patch.22a4262a53cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334385#discussion_r1731865904
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  pythonImportsCheck = [ "pymssql" ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/pymssql/pymssql/blob/v${version}/ChangeLog.rst";
> +    description = "Simple database interface for Python that builds on top of FreeTDS to provide a Python DB-API (PEP-249) interface to Microsoft SQL Server";
> +    homepage = "https://github.com/pymssql/pymssql";
> +    license = licenses.lgpl21Only;

```suggestion
    license = licenses.lgpl21Plus;
```
https://github.com/pymssql/pymssql/blob/v2.3.1/setup.py#L11
