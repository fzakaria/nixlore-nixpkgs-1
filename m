From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 14:07:17 +0000
Message-ID: <324127.rc1712994387@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1712991167@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1712991167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1712994387
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,318 @@
> [...]
> +      inherit (meta)
> +        description
> +        homepage
> +        license
> +        maintainers
> +        platforms
> +        ;
> +      mainProgram = "machine-learning";

Are we really nitting here to encourage _bad_ practices?
And "readable" is a subjective opinion, knowing exactly what's inherited to me is more "readable". But again that's nothing to do with why I gave the original feedback.
