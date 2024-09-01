From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Sun, 01 Sep 2024 16:15:12 +0000
Message-ID: <327446.rc1740156091@nixpkgs.nixlore.dev>
In-Reply-To: <327446.patch.97fb6ff0a657@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev> <327446.patch.97fb6ff0a657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1740156091
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13513,6 +13517,8 @@ self: super: with self; {
>  
>    qmk-dotty-dict = callPackage ../development/python-modules/qmk-dotty-dict { };
>  
> +  qwt = callPackage ../development/python-modules/qwt { };

```suggestion
  pythonqwt = callPackage ../development/python-modules/pythonqwt { };
```
https://pypi.org/project/PythonQwt/ exists but https://pypi.org/project/qwt/ doesn't
