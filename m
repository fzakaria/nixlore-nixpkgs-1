From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymssql: init at 2.3.0
Date: Tue, 13 Aug 2024 11:52:42 +0000
Message-ID: <334343.rc1715165208@nixpkgs.nixlore.dev>
In-Reply-To: <334343.patch.01a8f3dca48b@nixpkgs.nixlore.dev>
References: <334343@nixpkgs.nixlore.dev> <334343.patch.01a8f3dca48b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334343#discussion_r1715165208
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    freetds
> +  ];
> +
> +  propagatedBuildInputs = [ sqlparse ];
> +
> +  pythonImportsCheck = [ "pymssql" ];
> +
> +  meta = with lib; {

```suggestion
  meta = with lib; {
    changelog = "https://github.com/pymssql/pymssql/blob/v${version}/ChangeLog.rst";
```
