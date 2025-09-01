From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 01 Sep 2025 14:14:17 +0000
Message-ID: <348655.rc2314084026@nixpkgs.nixlore.dev>
In-Reply-To: <348655.patch.f5a7c679db79@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.patch.f5a7c679db79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2314084026
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1286,6 +1286,12 @@
> [...]
>      name = "Alec Snyder";
>    };
> +  allout58 = {
> +    email = "jamesthollowell@gmail.com";
> +    github = "allout58";
> +    githubId = 2939703;
> +    name = "James Hollowell";
> +  };

This should be its own commit (`maintainers: add allout58`).
