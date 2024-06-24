From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-responses: init at 0.5.1
Date: Mon, 24 Jun 2024 03:26:31 +0000
Message-ID: <321862.rc1650290469@nixpkgs.nixlore.dev>
In-Reply-To: <321862.patch.bc28437f2c8e@nixpkgs.nixlore.dev>
References: <321862@nixpkgs.nixlore.dev> <321862.patch.bc28437f2c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321862#discussion_r1650290469
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12271,6 +12271,7 @@ self: super: with self; {
>    pytest-rerunfailures = callPackage ../development/python-modules/pytest-rerunfailures { };
>  
>    pytest-resource-path = callPackage ../development/python-modules/pytest-resource-path { };
> +  pytest-responses = callPackage ../development/python-modules/pytest-responses { };

nit: leave a space between packages in this file to help prevent future merge conflicts
```suggestion

  pytest-responses = callPackage ../development/python-modules/pytest-responses { };
```
