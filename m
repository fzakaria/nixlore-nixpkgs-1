From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 29 Apr 2025 06:29:41 +0000
Message-ID: <388735.rc2065589702@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2063140564@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2063140564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2065589702
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    torch
> +    tqdm
> +    transformers
> +    trl
> +    tyro
> +  ];
> +
> +  # Note: The source repository contains no test

The sad world of data scientist code? Makes me want to contribute to their projects just to add some.
