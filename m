From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mamba-ssm: init at 2.2.2
Date: Sat, 14 Sep 2024 00:06:26 +0000
Message-ID: <341195.rc1759620855@nixpkgs.nixlore.dev>
In-Reply-To: <341195.rc1757971907@nixpkgs.nixlore.dev>
References: <341195@nixpkgs.nixlore.dev> <341195.rc1757971907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341195#discussion_r1759620855
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/causal-conv1d/default.nix b/pkgs/development/python-modules/causal-conv1d/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-p5x5u3zEmEMN3mWd88o3jmcpKUnovTvn7I9jIOj/ie0=";
> +  };
> +
> +  build-system = [
> +    ninja
> +    which
> +  ];

We are in the migration process and there is no difference in implementation between `build-system` and `nativeBuildInputs` for compatibility.
Thanks for your understanding.
