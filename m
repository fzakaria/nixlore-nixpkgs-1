From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zephyr-test-management: init at 0.2.1
Date: Tue, 10 Dec 2024 08:19:05 +0000
Message-ID: <363689.rc1877563970@nixpkgs.nixlore.dev>
In-Reply-To: <363689.rc1876914687@nixpkgs.nixlore.dev>
References: <363689@nixpkgs.nixlore.dev> <363689.rc1876914687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363689#discussion_r1877563970
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zephyr-test-management/default.nix b/pkgs/development/python-modules/zephyr-test-management/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    pname = "zephyr_test_management";
> +    inherit version;
> +    hash = "sha256-bzRtiDoNbMfUKeHgVVomcX+RHaY2D0gAsWFuGahykVE=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  propagatedBuildInputs = [ requests ];

Done.
