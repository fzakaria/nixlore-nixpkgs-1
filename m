From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 11 Mar 2025 06:33:48 +0000
Message-ID: <388735.rc1988496143@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.ac3441361a9d@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.ac3441361a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r1988496143
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    datasets
> +    huggingface_hub
> +    pandas
> +    fire
> +    tqdm
> +  ];
> +
> +  doCheck = false;

Can you also add a comment explaining why it is disabled? (no tests, broken, requirements, ...)
