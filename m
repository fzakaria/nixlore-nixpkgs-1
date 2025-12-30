From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Tue, 30 Dec 2025 14:26:19 +0000
Message-ID: <415364.rc2653120668@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2653085438@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2653085438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2653120668
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pennylane/default.nix b/pkgs/development/python-modules/pennylane/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    tomlkit
> +    typing-extensions
> +    packaging
> +    diastatic-malt
> +    numpy
> +  ];
> +
> +  disabledTestPaths = [

A lot of the tests are breaking since it is not compatible with jax 0.8 only 0.6.0. I could package 0.6.0 to fix this. Also the test suite is very computationally intensive.
