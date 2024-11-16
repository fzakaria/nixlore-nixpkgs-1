From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytelegrambotapi: 4.23.0 -> 4.24.0
Date: Sat, 16 Nov 2024 14:58:35 +0000
Message-ID: <356419.rc1844992795@nixpkgs.nixlore.dev>
In-Reply-To: <356419.patch.a610bfb8a2da@nixpkgs.nixlore.dev>
References: <356419@nixpkgs.nixlore.dev> <356419.patch.a610bfb8a2da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356419#discussion_r1844992795
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pytelegrambotapi";
> -  version = "4.23.0";
> +  version = "4.24.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
