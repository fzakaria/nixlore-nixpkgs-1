From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packages luarocks updater as pyproject package
Date: Sat, 21 Sep 2024 22:02:50 +0000
Message-ID: <343584.rc1769662133@nixpkgs.nixlore.dev>
In-Reply-To: <343584.patch.78010e91edf9@nixpkgs.nixlore.dev>
References: <343584@nixpkgs.nixlore.dev> <343584.patch.78010e91edf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343584#discussion_r1769662133
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarocks-packages-updater/package.nix b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
> @@ -16,52 +12,45 @@ let
> [...]
>  
>    nativeBuildInputs = [
>      makeWrapper
> -    python3Packages.wrapPython
> +    python3Packages.setuptools
>    ];
> +
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
