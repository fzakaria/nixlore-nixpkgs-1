From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymssql: init at 2.3.0
Date: Tue, 13 Aug 2024 11:51:15 +0000
Message-ID: <334343.rc1715162572@nixpkgs.nixlore.dev>
In-Reply-To: <334343.patch.01a8f3dca48b@nixpkgs.nixlore.dev>
References: <334343@nixpkgs.nixlore.dev> <334343.patch.01a8f3dca48b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334343#discussion_r1715162572
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11829,6 +11829,8 @@ self: super: with self; {
>  
>    pymvglive = callPackage ../development/python-modules/pymvglive { };
>  
> +  pymssql = callPackage ../development/python-modules/pymssql { };

This file should be sorted alphabetically.
