From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.djangorestframework-jsonp: init at 1.0.2
Date: Tue, 22 Oct 2024 13:25:11 +0000
Message-ID: <350423.rc1810725439@nixpkgs.nixlore.dev>
In-Reply-To: <350423.patch.d56e52fd4634@nixpkgs.nixlore.dev>
References: <350423@nixpkgs.nixlore.dev> <350423.patch.d56e52fd4634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350423#discussion_r1810725439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework-jsonp/default.nix b/pkgs/development/python-modules/djangorestframework-jsonp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pytestCheckHook,
> +  djangorestframework,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "djangorestframework-jsonp";
> +  version = "1.0.2";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
please see the language docs for details
