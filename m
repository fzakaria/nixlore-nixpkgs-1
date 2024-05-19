From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] challenger: init at 0.10.0
Date: Sun, 19 May 2024 09:01:44 +0000
Message-ID: <312528.rc1605985278@nixpkgs.nixlore.dev>
In-Reply-To: <312528.rc1605602277@nixpkgs.nixlore.dev>
References: <312528@nixpkgs.nixlore.dev> <312528.rc1605602277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312528#discussion_r1605985278
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/challenger/package.nix b/pkgs/by-name/ch/challenger/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    url = "https://git.taler.net/challenger.git";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-fjT3igPQ9dQtOezwZVfK5fBaL22FKOCbjUF0U1urK0g=";
> +  };
> +
> +  # https://git.taler.net/challenger.git/tree/bootstrap
> +  preAutoreconf = ''
> +    cd contrib

In this context, what's the difference between using `cd` or `pushd` ?
