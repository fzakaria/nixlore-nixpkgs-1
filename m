From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler.yml: add COSMIC topic
Date: Wed, 30 Apr 2025 14:10:31 +0000
Message-ID: <402913.rc2068750330@nixpkgs.nixlore.dev>
In-Reply-To: <402913.rc2067436470@nixpkgs.nixlore.dev>
References: <402913@nixpkgs.nixlore.dev> <402913.rc2067436470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402913#discussion_r2068750330
X-GitHub-Login: thefossguy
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

> This will also get non-official cosmic packages, such as `cosmic-ext-ctl`. But it is still COSMIC related software, so I guess it is fine

That's fine for me. Actually preferable. If someone new to cosmic packaging wants help, for whatever reason, one of us can jump in.
