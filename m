From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.2 (and dependencies)
Date: Sat, 02 Nov 2024 13:26:48 +0000
Message-ID: <353033.rc1826569134@nixpkgs.nixlore.dev>
In-Reply-To: <353033.patch.48351d1a115a@nixpkgs.nixlore.dev>
References: <353033@nixpkgs.nixlore.dev> <353033.patch.48351d1a115a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353033#discussion_r1826569134
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lorem/default.nix b/pkgs/development/python-modules/python-lorem/default.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  setuptools,
> +  python3Packages,

```suggestion
  pytestCheckHook,
```
