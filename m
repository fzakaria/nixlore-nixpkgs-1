From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: add findcrypt extension
Date: Fri, 20 Sep 2024 12:33:46 +0000
Message-ID: <343256.rc1768545811@nixpkgs.nixlore.dev>
In-Reply-To: <343256.patch.91e208ae0236@nixpkgs.nixlore.dev>
References: <343256@nixpkgs.nixlore.dev> <343256.patch.91e208ae0236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343256#discussion_r1768545811
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23638,5 +23638,13 @@
> [...]
> +    email = "nixos@bonusplay.pl";
> +    matrix = "@bonus:bonusplay.pl";
> +    github = "BonusPlay";
> +    githubId = 8405359;
> +    keys = [ { fingerprint = "8279 6487 A4CA 2A28 E8B3  3CD6 C7F9 9743 6A20 4683"; } ];
> +  };
>  }
>  # Keep the list alphabetically sorted.

^ you should probably move this a bit further up
