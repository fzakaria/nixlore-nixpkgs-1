From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Sun, 28 Sep 2025 13:03:42 +0000
Message-ID: <415364.rc2385757138@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2147807679@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2147807679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2385757138
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pennylane/default.nix b/pkgs/development/python-modules/pennylane/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    repo = "pennylane";
> +    tag = "v${version}";
> +    hash = "sha256-jJJOZ+VUO3oxi5O65QxnxMn8mzwlEBGe1Kgz2WdtcfQ=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  doCheck = false;

Reenabled.
