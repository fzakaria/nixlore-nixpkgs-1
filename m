From: "camerondugan" <camerondugan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Tue, 27 Aug 2024 17:43:02 +0000
Message-ID: <337490.rc1733288694@nixpkgs.nixlore.dev>
In-Reply-To: <337490.rc1733266674@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.rc1733266674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1733288694
X-GitHub-Login: camerondugan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgs.which # removes comp warning
> +  ];
> +
> +  buildInputs = [
> +    pkgs.fzf # enables fuzzy finding

Ok, good to know. Definitely above my skill level. I'll just remove fzf for now.
