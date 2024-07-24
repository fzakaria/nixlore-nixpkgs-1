From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Wed, 24 Jul 2024 18:30:09 +0000
Message-ID: <328258.rc1690261487@nixpkgs.nixlore.dev>
In-Reply-To: <328258.patch.5377367b0db6@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.patch.5377367b0db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1690261487
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyairports/default.nix b/pkgs/development/python-modules/pyairports/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-PWCnJ/zk2oG5xjk+qK4LM9Z7N+zjRN/8hj90njrWK80=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  meta = with lib; {
> +    description = "pyairports is a package which enables airport lookup by 3-letter IATA code.";
> +    #changelog = ""; # package does not have one

can remove this commented `changelog`
