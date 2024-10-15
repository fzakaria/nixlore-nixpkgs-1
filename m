From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsdiag: init at 2.5.0
Date: Tue, 15 Oct 2024 11:48:26 +0000
Message-ID: <348593.rc1801014897@nixpkgs.nixlore.dev>
In-Reply-To: <348593.patch.ff5ebf9e583d@nixpkgs.nixlore.dev>
References: <348593@nixpkgs.nixlore.dev> <348593.patch.ff5ebf9e583d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348593#discussion_r1801014897
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cymruwhois/default.nix b/pkgs/development/python-modules/cymruwhois/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "python-cymruwhois";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-d9m668JYI9mxUycoVWyaDCR7SOca+ebymZxWtgSPWNU=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ pymemcache ];

`pymemcache` seems `optional-dependencies`.
https://github.com/JustinAzoff/python-cymruwhois/blob/bece36ef8994d42b9ea1bc867f56de6a68a822a4/setup.py#L37-L41
