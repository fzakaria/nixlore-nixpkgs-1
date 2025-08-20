From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.doubles: init at 1.5.3
Date: Wed, 20 Aug 2025 14:30:48 +0000
Message-ID: <357592.rc2288374395@nixpkgs.nixlore.dev>
In-Reply-To: <357592.rc2288201447@nixpkgs.nixlore.dev>
References: <357592@nixpkgs.nixlore.dev> <357592.rc2288201447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357592#discussion_r2288374395
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doubles/default.nix b/pkgs/development/python-modules/doubles/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pytestCheckHook,
> +  setuptools,
> +  coverage,
> +  six,
> +}:
> +
> +buildPythonPackage rec {
> +

You’re right, I’ve removed it.
