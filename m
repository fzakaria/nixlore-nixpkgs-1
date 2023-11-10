From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.tinygrad: init at 0.7.0
Date: Fri, 10 Nov 2023 09:57:52 +0000
Message-ID: <265216.rc1389183981@nixpkgs.nixlore.dev>
In-Reply-To: <265216.patch.6865c3bc5565@nixpkgs.nixlore.dev>
References: <265216@nixpkgs.nixlore.dev> <265216.patch.6865c3bc5565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265216#discussion_r1389183981
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-lXpMqG8yNYkYZ0LZh5ERYCViELTauwiijDRAmQZIfQI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel
> +  ];
> +

Please add propagatedBuildInputs.
https://github.com/tinygrad/tinygrad/blob/8b354b3f73116e3acaad41cf55281de242709506/setup.py#L22
