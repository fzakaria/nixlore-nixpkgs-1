From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Sun, 04 Feb 2024 16:44:41 +0000
Message-ID: <281805.rc1477367422@nixpkgs.nixlore.dev>
In-Reply-To: <281805.rc1477333074@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev> <281805.rc1477333074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#discussion_r1477367422
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dopewars/package.nix b/pkgs/by-name/do/dopewars/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "benmwebb";
> +    repo = "dopewars";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-CpgqRYmrfOFxhC7yAS2OqRBi4r3Vesq3+7a0q5rc3vM=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoconf automake autoreconfHook makeWrapper ];
> +  buildInputs = [ curl gtk3 ncurses ];

Thank you!
