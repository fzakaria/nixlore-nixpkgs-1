From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mediagoblin: init at 0.14.0, nixos/mediagoblin: init
Date: Thu, 31 Oct 2024 09:23:47 +0000
Message-ID: <350578.rc1824135568@nixpkgs.nixlore.dev>
In-Reply-To: <350578.patch.7d797d8b678b@nixpkgs.nixlore.dev>
References: <350578@nixpkgs.nixlore.dev> <350578.patch.7d797d8b678b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350578#discussion_r1824135568
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix b/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  fetchFromGitHub,
> +  pytestCheckHook,
> +  setuptools,
> +  sqlalchemy,
> +  wtforms,
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

```suggestion
python3Packages.buildPythonPackage rec {
```
