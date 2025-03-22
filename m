From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Sat, 22 Mar 2025 02:09:15 +0000
Message-ID: <388735.rc2008618232@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2006215223@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2006215223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2008618232
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    peft
> +    huggingface-hub
> +    hf-transfer
> +    cut-cross-entropy
> +  ];
> +
> +  # The source repository contains no test
> +  doCheck = false;

i believe you can remove these lines using a `.patch` file
