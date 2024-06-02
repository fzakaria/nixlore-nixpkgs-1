From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinxcontrib-moderncmakedomain init at 3.29.0
Date: Sun, 02 Jun 2024 22:18:21 +0000
Message-ID: <305426.rc1623661923@nixpkgs.nixlore.dev>
In-Reply-To: <305426.patch.c2a6507f0591@nixpkgs.nixlore.dev>
References: <305426@nixpkgs.nixlore.dev> <305426.patch.c2a6507f0591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305426#discussion_r1623661923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-UeJZ6R9Y0XzA+skwf9QBBqpZ1ayqdBiHkD/DZgNh0aE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    hatchling
> +    sphinx
> +  ];
> +

Please run the tests https://github.com/scikit-build/moderncmakedomain/tree/main/tests
