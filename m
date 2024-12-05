From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchtnt: init at 0.2.4
Date: Thu, 05 Dec 2024 12:39:05 +0000
Message-ID: <361470.rc1871310616@nixpkgs.nixlore.dev>
In-Reply-To: <361470.patch.07d388a43bf4@nixpkgs.nixlore.dev>
References: <361470@nixpkgs.nixlore.dev> <361470.patch.07d388a43bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361470#discussion_r1871310616
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchtnt/default.nix b/pkgs/development/python-modules/torchtnt/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    "torchtnt"
> +  ];
> +
> +  # Tests are not included in Pypi archive
> +  doCheck = false;
> +
> +  meta = {
> +    description = "lightweight library for PyTorch training tools and utilities";

```suggestion
    description = "Lightweight library for PyTorch training tools and utilities";
```
nit pick
