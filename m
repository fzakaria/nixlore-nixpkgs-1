From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Thu, 29 Aug 2024 01:50:49 +0000
Message-ID: <325541.rc1735466665@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.1bcf1661fc37@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.1bcf1661fc37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1735466665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/translation-finder/default.nix b/pkgs/development/python-modules/translation-finder/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "translation-finder";
> +  version = "2.16";
> +
> +  src = fetchPypi {
> +    pname = "translation-finder";
> +    inherit version;

```suggestion
    inherit pname version;
```
