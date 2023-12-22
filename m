From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-markdownx: init at 4.0.7
Date: Fri, 22 Dec 2023 11:34:17 +0000
Message-ID: <275915.rc1434982373@nixpkgs.nixlore.dev>
In-Reply-To: <275915.patch.6cdf7b80ebf8@nixpkgs.nixlore.dev>
References: <275915@nixpkgs.nixlore.dev> <275915.patch.6cdf7b80ebf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275915#discussion_r1434982373
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-markdownx/default.nix b/pkgs/development/python-modules/django-markdownx/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, python
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "django-markdownx";
> +  version = "4.0.7";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
Could you please use `pyproject = true` instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
