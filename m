From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.json2html: init at 1.3.0
Date: Sat, 20 Jul 2024 21:49:14 +0000
Message-ID: <328745.rc1685541169@nixpkgs.nixlore.dev>
In-Reply-To: <328745.patch.abe3bede121a@nixpkgs.nixlore.dev>
References: <328745@nixpkgs.nixlore.dev> <328745.patch.abe3bede121a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328745#discussion_r1685541169
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json2html/default.nix b/pkgs/development/python-modules/json2html/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "json2html";
> +  version = "1.1.1";

```suggestion
  version = "1.3.0";
```
Pypy has 1.3.0.
https://pypi.org/project/json2html/

https://github.com/softvar/json2html/releases/tag/v1.3.0

Why 1.1.1?
