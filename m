From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 17 Mar 2024 06:31:37 +0000
Message-ID: <296461.rc1527423540@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1527383024@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1527383024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1527423540
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  souceRoot = "${src.name}/libmambapy";
> +
> +  preBuild = ''
> +    mkdir cmake-build
> +    cd cmake-build
> +    cmake $src -GNinja -DBUILD_LIBMAMBAPY=on

`skbuild` doesn't get used. I didn't know about the `removePythonDeps`.
