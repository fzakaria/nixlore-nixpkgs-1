From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Wed, 25 Sep 2024 16:15:25 +0000
Message-ID: <336801.rc1775528985@nixpkgs.nixlore.dev>
In-Reply-To: <336801.rc1772864491@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.rc1772864491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1775528985
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    darwinFrameworks.GameplayKit
> +    darwinFrameworks.MetalPerformanceShaders
> +  ];
> +
> +  checkPhase = ''
> +    # TODO: This library does not follow standard testing with pytest
> +    # and implemented its own test runner bootstrapping unittest
> +    python3 setup.py test

I tried, it just fails with internal errors, not running any tests. In the source code testing is managed by this code and has additional bootstrapping in setup.py
