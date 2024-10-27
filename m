From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stravaweblib: init at 0.0.8
Date: Sun, 27 Oct 2024 09:37:57 +0000
Message-ID: <350041.rc1818023503@nixpkgs.nixlore.dev>
In-Reply-To: <350041.rc1818022688@nixpkgs.nixlore.dev>
References: <350041@nixpkgs.nixlore.dev> <350041.rc1818022688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350041#discussion_r1818023503
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  setuptools-scm,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "stravaweblib";
> +  version = "0.0.8";
> +
> +  disabled = pythonOlder "3.4";

Addressed in 57b4a24f4d4d
