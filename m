From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.docling-parse: init at 2.0.2
Date: Sun, 03 Nov 2024 02:27:23 +0000
Message-ID: <353183.rc1826889861@nixpkgs.nixlore.dev>
In-Reply-To: <353183.patch.5d377ab649b4@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev> <353183.patch.5d377ab649b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183#discussion_r1826889861
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mean-average-precision/default.nix b/pkgs/development/python-modules/mean-average-precision/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    numpy
> +    pandas
> +  ];
> +
> +  pythonImportsCheck = [
> +    "mean_average_precision"
> +  ];
> +

Are there no tests?
