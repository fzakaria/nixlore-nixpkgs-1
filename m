From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pastedeploy: 3.0.1 -> 3.1
Date: Mon, 04 Nov 2024 10:08:45 +0000
Message-ID: <341434.rc1827482115@nixpkgs.nixlore.dev>
In-Reply-To: <341434.patch.b2d96f2c1d36@nixpkgs.nixlore.dev>
References: <341434@nixpkgs.nixlore.dev> <341434.patch.b2d96f2c1d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341434#discussion_r1827482115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pastedeploy/default.nix b/pkgs/development/python-modules/pastedeploy/default.nix
> @@ -4,27 +4,30 @@
> [...]
>      rev = "refs/tags/${version}";
>      hash = "sha256-8MNeOcYPEYAfghZN/K/1v/tAAdgz/fCvuVnBoru+81Q=";
>    };
>  
>    postPatch = ''
>      substituteInPlace pytest.ini \
> -      --replace " --cov" ""
> +      --replace-fail " --cov" ""

We could also use pytest-cov-stub
