From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] challenger: init at 0.10.0
Date: Mon, 20 May 2024 19:12:01 +0000
Message-ID: <312528.rc1607167140@nixpkgs.nixlore.dev>
In-Reply-To: <312528.rc1605602277@nixpkgs.nixlore.dev>
References: <312528@nixpkgs.nixlore.dev> <312528.rc1605602277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312528#discussion_r1607167140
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

I have no clue, I'm asking @AndersonTorres actually :)
