From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] weblate: address additional review on package and dependencies
Date: Sat, 31 Aug 2024 10:48:34 +0000
Message-ID: <338217.rc1739670956@nixpkgs.nixlore.dev>
In-Reply-To: <338217.patch.c176e944d0d0@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev> <338217.patch.c176e944d0d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217#discussion_r1739670956
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-crispy-bootstrap5/default.nix b/pkgs/development/python-modules/django-crispy-bootstrap5/default.nix
> @@ -12,7 +12,8 @@
>  buildPythonPackage rec {
>    pname = "django-crispy-bootstrap5";
>    version = "2024.2";
> -  format = "pyproject";
> +

```suggestion
```
tiny nit, probably don't need an extra line here
