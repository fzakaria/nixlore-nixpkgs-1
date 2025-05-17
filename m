From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] upsies: init at 2025.04.21
Date: Sat, 17 May 2025 15:58:32 +0000
Message-ID: <407500.rc2094155110@nixpkgs.nixlore.dev>
In-Reply-To: <407500.patch.2b16a5886b94@nixpkgs.nixlore.dev>
References: <407500@nixpkgs.nixlore.dev> <407500.patch.2b16a5886b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407500#discussion_r2094155110
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiobtclientapi/default.nix b/pkgs/development/python-modules/aiobtclientapi/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pytest-mock,
> +  pytestCheckHook,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aiobtclientapi";
> +  version = "2.0.0-unstable-2025-03-08";

Wrong commit title.

Also, I contacted the author who advised staying away from the 2.0.0 version for now, it is not thoroughly tested.
