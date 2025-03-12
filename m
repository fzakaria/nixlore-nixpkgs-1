From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.karney: init at 1.0.10
Date: Wed, 12 Mar 2025 08:58:12 +0000
Message-ID: <385993.rc1990988298@nixpkgs.nixlore.dev>
In-Reply-To: <385993.patch.3ff60d72fd35@nixpkgs.nixlore.dev>
References: <385993@nixpkgs.nixlore.dev> <385993.patch.3ff60d72fd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385993#discussion_r1990988298
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/karney/default.nix b/pkgs/development/python-modules/karney/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  hypothesis,
> +  numpy,
> +  poetry-core,
> +  pytestCheckHook,
> +  setuptools,

unused
