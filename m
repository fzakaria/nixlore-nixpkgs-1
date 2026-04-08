From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastf1: init at 3.6.0
Date: Wed, 08 Apr 2026 00:23:38 +0000
Message-ID: <418309.rc3048554938@nixpkgs.nixlore.dev>
In-Reply-To: <418309.rc2995189314@nixpkgs.nixlore.dev>
References: <418309@nixpkgs.nixlore.dev> <418309.rc2995189314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418309#discussion_r3048554938
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastf1/default.nix b/pkgs/development/python-modules/fastf1/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  # test deps
> +  requests-mock,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "fastf1";
> +  version = "3.6.1"; # not bumping to 3.7.0 (or newer), as 3.7.0 introduces a new requirement (signalrcore) which is not available in nixpkgs

No need to open a separate PR for that. Just add the commit to this PR.
