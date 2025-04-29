From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler.yml: add COSMIC topic
Date: Tue, 29 Apr 2025 21:11:36 +0000
Message-ID: <402913.rc2067436470@nixpkgs.nixlore.dev>
In-Reply-To: <402913.patch.83247c0d415a@nixpkgs.nixlore.dev>
References: <402913@nixpkgs.nixlore.dev> <402913.patch.83247c0d415a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402913#discussion_r2067436470
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -32,6 +32,16 @@
> [...]
> +"6.topic: COSMIC":
> +  - any:
> +    - changed-files:
> +      - any-glob-to-any-file:
> +        - nixos/modules/services/desktop-managers/cosmic.nix
> +        - nixos/modules/services/display-managers/cosmic-greeter.nix
> +        - nixos/tests/cosmic.nix
> +        - pkgs/by-name/co/cosmic-*/**/*

This will also get non-official cosmic packages, such as `cosmic-ext-ctl`. But it is still COSMIC related software, so I guess it is fine
