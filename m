From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ucsmsdk: 0.9.21 -> 0.9.22
Date: Sun, 25 May 2025 02:28:41 +0000
Message-ID: <410566.rc2106065906@nixpkgs.nixlore.dev>
In-Reply-To: <410566.patch.ba3a4bdcc5fc@nixpkgs.nixlore.dev>
References: <410566@nixpkgs.nixlore.dev> <410566.patch.ba3a4bdcc5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410566#discussion_r2106065906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ucsmsdk/default.nix b/pkgs/development/python-modules/ucsmsdk/default.nix
> @@ -8,14 +8,14 @@
> [...]
>      owner = "CiscoUcs";
>      repo = "ucsmsdk";
>      tag = "v${version}";
> -    hash = "sha256-iqwU42Im4/YyxefkJZ8Zn5CddjUzuZk/7zjLD/0pHm4=";
> +    hash = "sha256-zpb43Id6uHBKpEORDGKNW8lXP10fQJm9lGOztxaTZSI=";
>    };
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
