From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lprobe: init at 0.1.3
Date: Thu, 29 Aug 2024 06:52:59 +0000
Message-ID: <337174.rc1735663845@nixpkgs.nixlore.dev>
In-Reply-To: <337174.r2267829931@nixpkgs.nixlore.dev>
References: <337174@nixpkgs.nixlore.dev> <337174.r2267829931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337174#discussion_r1735663845
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -293,6 +293,16 @@ with lib.maintainers;
> [...]
> +      cageyv
> +    ];
> +    scope = "Maintain lprobe";
> +    shortName = "fivexl";
> +    enableFeatureFreezePing = false;
> +    githubTeams = [ "fivexl" ];
> +  };
> +

Do we need a team to maintain a single package?

I would expect a team for things like GNOME, GPU drivers, etc.
