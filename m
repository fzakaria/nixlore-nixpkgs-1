From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.snappy: init at 3.2
Date: Sun, 25 May 2025 19:55:57 +0000
Message-ID: <409968.rc2106292739@nixpkgs.nixlore.dev>
In-Reply-To: <409968.patch.9315c6acff28@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev> <409968.patch.9315c6acff28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968#discussion_r2106292739
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fxrays/default.nix b/pkgs/development/python-modules/fxrays/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    # release of version 1.3.6
> +    rev = "f02aaab228972044ca4e39fa55fdd46b3768900e";
> +    sha256 = "sha256-IwEY54zDXqMci7WRvhueDJidTsbMwv6eqQSGZzFOtnQ";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  nativeBuildInputs = [ cython ];

I am unsure about this; I have seen usages in `build-system` too.
I'll leave this comment here for the next reviewer to take a look at.
