From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Sun, 15 Jun 2025 12:33:04 +0000
Message-ID: <415364.rc2147807679@nixpkgs.nixlore.dev>
In-Reply-To: <415364.patch.7e9b9e21eb85@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.patch.7e9b9e21eb85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2147807679
X-GitHub-Login: Aleksanaa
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

Why is it disabled?
