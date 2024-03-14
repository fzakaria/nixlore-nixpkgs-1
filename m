From: "mihaimaruseac" <mihaimaruseac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magika: init at 0.5.0
Date: Thu, 14 Mar 2024 04:53:18 +0000
Message-ID: <291462.rc1524239273@nixpkgs.nixlore.dev>
In-Reply-To: <291462.rc1522811839@nixpkgs.nixlore.dev>
References: <291462@nixpkgs.nixlore.dev> <291462.rc1522811839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291462#discussion_r1524239273
X-GitHub-Login: mihaimaruseac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    click
> +    numpy
> +    onnxruntime
> +    python-dotenv
> +    tabulate
> +    tqdm
> +  ];
> +

I'll add it to make sure we can support all Python versions.
