From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Wed, 14 Feb 2024 15:52:04 +0000
Message-ID: <286496.rc1489702493@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.cb530375ad01@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.cb530375ad01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1489702493
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-workflow/default.nix b/pkgs/development/python-modules/pytest-workflow/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, pyyaml
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pytest-workflow";
> +  version = "2.0.1";
> +  pyproject = true;
> +

The package should also indicate that it requires at least Python 3.7 (e.g. through `pythonOlder`).
