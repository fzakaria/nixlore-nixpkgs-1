From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Wed, 31 Dec 2025 11:36:11 +0000
Message-ID: <415364.rc2655258054@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2653087172@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2653087172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2655258054
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pennylane/default.nix b/pkgs/development/python-modules/pennylane/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    repo = "pennylane";
> +    tag = "v${version}";
> +    hash = "sha256-in57w19nWUUqVhK63ObQ3HSnphKmcmw8feqh/Aypm7c=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  doCheck = false; # Tests are very time consuming

There are many tests that depend on pennylane-lightning and I have not packaged that yet. Wanted to do it in a separate PR.
