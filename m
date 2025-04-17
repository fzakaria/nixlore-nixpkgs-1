From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Thu, 17 Apr 2025 10:01:45 +0000
Message-ID: <388735.rc2048639795@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2048600178@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2048600178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2048639795
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      withTransformers
> +      accelerate
> +      datasets
> +      huggingface_hub
> +      pandas
> +      fire
> +      tqdm
> +    ];

OK it has been suggested, but why not using that then?
