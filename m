From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.1.1 (and dependencies)
Date: Wed, 20 Mar 2024 15:49:10 +0000
Message-ID: <295583.rc1532341992@nixpkgs.nixlore.dev>
In-Reply-To: <295583.patch.374bc9c89fc8@nixpkgs.nixlore.dev>
References: <295583@nixpkgs.nixlore.dev> <295583.patch.374bc9c89fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295583#discussion_r1532341992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daltonlens/default.nix b/pkgs/development/python-modules/daltonlens/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    setuptools-git
> +  ];
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    pillow
> +  ];
> +

Please execute the tests https://github.com/DaltonLens/DaltonLens-Python/tree/master/tests
