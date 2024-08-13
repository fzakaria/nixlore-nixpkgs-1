From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pymssql: init at 2.3.0
Date: Tue, 13 Aug 2024 14:21:49 +0000
Message-ID: <334385.rc1715388477@nixpkgs.nixlore.dev>
In-Reply-To: <334385.patch.22a4262a53cd@nixpkgs.nixlore.dev>
References: <334385@nixpkgs.nixlore.dev> <334385.patch.22a4262a53cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334385#discussion_r1715388477
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11809,6 +11809,8 @@ self: super: with self; {
>  
>    pymsgbox = callPackage ../development/python-modules/pymsgbox { };
>  
> +  pymssql = callPackage ../development/python-modules/pymssql { krb5-c = pkgs.krb5; };

```suggestion
  pymssql = callPackage ../development/python-modules/pymssql {
    krb5-c = pkgs.krb5;
  };
```
