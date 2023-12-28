From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-currentuser: init at 0.6.1
Date: Thu, 28 Dec 2023 06:13:20 +0000
Message-ID: <276157.rc1437412582@nixpkgs.nixlore.dev>
In-Reply-To: <276157.patch.8ba22afa7e35@nixpkgs.nixlore.dev>
References: <276157@nixpkgs.nixlore.dev> <276157.patch.8ba22afa7e35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276157#discussion_r1437412582
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-currentuser/default.nix b/pkgs/development/python-modules/django-currentuser/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +let
> +  version = "0.6.1";
> +in
> +buildPythonPackage {
> +  pname = "django-currentuser";
> +  inherit version;
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
Please use `pyproject = true` instead.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
