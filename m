From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Mon, 24 Feb 2025 08:13:56 +0000
Message-ID: <384329.rc1967178200@nixpkgs.nixlore.dev>
In-Reply-To: <384329.rc1966913092@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.rc1966913092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1967178200
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
> @@ -0,0 +1,46 @@
> +{
> +  buildPythonPackage,
> +  fetchFromGitea,
> +  lib,
> +  pytestCheckHook,
> +  setuptools,
> +  setuptools-scm,

Thanks, done for all packages added by the PR.

Actually, I always wondered about which order is typically used for the inputs but couldn't find any information on it. Out of curiosity, since I apparently also overlooked the (very helpful!) "Practical Contributing Advice" linked in [another comment](https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1966873348) by @MattSturgeon: is this (and similar best practices) documented somewhere?
