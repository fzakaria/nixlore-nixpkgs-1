From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neoteroi-mkdocs: init at 1.0.4
Date: Tue, 13 Feb 2024 20:26:02 +0000
Message-ID: <285561.rc1488533463@nixpkgs.nixlore.dev>
In-Reply-To: <285561.patch.352a41f7ce01@nixpkgs.nixlore.dev>
References: <285561@nixpkgs.nixlore.dev> <285561.patch.352a41f7ce01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285561#discussion_r1488533463
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/essentials/default.nix b/pkgs/development/python-modules/essentials/default.nix
> @@ -0,0 +1,38 @@
> +{
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +  pytestCheckHook,
> +  pythonImportsCheckHook,

```suggestion
```
