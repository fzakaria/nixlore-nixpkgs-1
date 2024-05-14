From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tubes: 0.2.1 -> 0.2.1-unstable-2023-11-06
Date: Tue, 14 May 2024 18:57:19 +0000
Message-ID: <311722.rc1600510906@nixpkgs.nixlore.dev>
In-Reply-To: <311722.patch.c07841f2840e@nixpkgs.nixlore.dev>
References: <311722@nixpkgs.nixlore.dev> <311722.patch.c07841f2840e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311722#discussion_r1600510906
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tubes/default.nix b/pkgs/development/python-modules/tubes/default.nix
> @@ -1,19 +1,30 @@
> [...]
> -  src = fetchPypi {
> -    pname = "Tubes";
> -    inherit version;
> -    hash = "sha256-WbkZfy+m9/xrwygd5VeXrccpu3XJxhO09tbEFZnw14s=";
> +  src = fetchFromGitHub {
> +    owner = "twisted";
> +    repo = "tubes";
> +    rev = version;

```suggestion
    rev = "b74680b8e7bcfe64362865356bb9461b77bbd5c0";
```
