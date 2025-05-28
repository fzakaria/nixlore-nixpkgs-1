From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.radian: convert to application
Date: Wed, 28 May 2025 19:48:38 +0000
Message-ID: <403632.rc2112635305@nixpkgs.nixlore.dev>
In-Reply-To: <403632.patch.a244d161ffac@nixpkgs.nixlore.dev>
References: <403632@nixpkgs.nixlore.dev> <403632.patch.a244d161ffac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403632#discussion_r2112635305
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radian/package.nix b/pkgs/by-name/ra/radian/package.nix
> @@ -1,30 +1,18 @@
> [...]
> -buildPythonPackage rec {
> +python3Packages.buildPythonApplication rec {
>    pname = "radian";
>    version = "0.6.13";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";
> +  disabled = python3Packages.pythonOlder "3.9";

```suggestion
```

Python 3.9 has been removed from nixpkgs
