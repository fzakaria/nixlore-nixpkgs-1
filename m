From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.autojinja: init at 1.14.1
Date: Thu, 22 Aug 2024 09:34:24 +0000
Message-ID: <335811.rc1726707900@nixpkgs.nixlore.dev>
In-Reply-To: <335811.patch.aa83e8ec4a5f@nixpkgs.nixlore.dev>
References: <335811@nixpkgs.nixlore.dev> <335811.patch.aa83e8ec4a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335811#discussion_r1726707900
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autojinja/default.nix b/pkgs/development/python-modules/autojinja/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  jinja2,
> +  lib,
> +  pytestCheckHook,
> +  setuptools,
> +  tox,
> +  twine,

```suggestion
```
