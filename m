From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cantools: 39.4.5 -> 39.4.8
Date: Fri, 20 Sep 2024 04:56:53 +0000
Message-ID: <343166.rc1767982597@nixpkgs.nixlore.dev>
In-Reply-To: <343166.patch.16c72659aca9@nixpkgs.nixlore.dev>
References: <343166@nixpkgs.nixlore.dev> <343166.patch.16c72659aca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343166#discussion_r1767982597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cantools/default.nix b/pkgs/development/python-modules/cantools/default.nix
> @@ -18,14 +18,14 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-WU8q6A3q24xrCOjhMi1C4lj0DULIDWiG2E4BQ/kLWiM=";
> +    hash = "sha256-sKdYCcfzoQntWyjJpH7QWQXUY0ZUWQTmTWpEpdqrwuQ=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
