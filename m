From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.runstats: init at 2.0.0
Date: Fri, 10 Jan 2025 16:58:06 +0000
Message-ID: <371277.rc1910661970@nixpkgs.nixlore.dev>
In-Reply-To: <371277.rc1910644089@nixpkgs.nixlore.dev>
References: <371277@nixpkgs.nixlore.dev> <371277.rc1910644089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371277#discussion_r1910661970
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/runstats/default.nix b/pkgs/development/python-modules/runstats/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pytestCheckHook,
> +  pytest-cov-stub,
> +  pytest-xdist,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "runstats";
> +  version = "2.0.0";

Will do. I read that pharagraph as "setting the pyproject=true is recommended for all pyproject python packages.". I think a rewording could help slow people like me :)
