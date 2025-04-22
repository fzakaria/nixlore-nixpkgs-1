From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-defaults: init at 0.2.9
Date: Tue, 22 Apr 2025 21:54:47 +0000
Message-ID: <399279.rc2054944626@nixpkgs.nixlore.dev>
In-Reply-To: <399279.patch.3e63f12d74dc@nixpkgs.nixlore.dev>
References: <399279@nixpkgs.nixlore.dev> <399279.patch.3e63f12d74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399279#discussion_r2054944626
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-defaults/default.nix b/pkgs/development/python-modules/colcon-defaults/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    pytest-repeat
> +    pytest-rerunfailures
> +  ];
> +
> +  disabledTestPaths = [
> +    # colcon packages are badly formatted. Therefore flake8 will fails and prevents the build
> +    "test/test_flake8.py"
> +    #scspell doesn't exist in `nmixpkgs` right now

scspell has been merged a couple of hours ago, so this should be updated.
