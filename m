From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.1.1 (and dependencies)
Date: Wed, 20 Mar 2024 15:48:26 +0000
Message-ID: <295583.rc1532340912@nixpkgs.nixlore.dev>
In-Reply-To: <295583.patch.66d8157ad165@nixpkgs.nixlore.dev>
References: <295583@nixpkgs.nixlore.dev> <295583.patch.66d8157ad165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295583#discussion_r1532340912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lorem/default.nix b/pkgs/development/python-modules/python-lorem/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, fetchPypi
> +, pythonOlder
> +, setuptools
> +}:
> +
> +buildPythonPackage rec {
> +  version = "1.3.0.post1";
> +  pname = "python-lorem";

```suggestion
  pname = "python-lorem";
  version = "1.3.0.post1";
```
