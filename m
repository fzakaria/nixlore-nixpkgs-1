From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hxtools: init at 2023122
Date: Sun, 25 Aug 2024 12:58:32 +0000
Message-ID: <337016.rc1730332283@nixpkgs.nixlore.dev>
In-Reply-To: <337016.rc1730046446@nixpkgs.nixlore.dev>
References: <337016@nixpkgs.nixlore.dev> <337016.rc1730046446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337016#discussion_r1730332283
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      mit
> +      bsd2Patent
> +      lgpl21Plus
> +      gpl2Plus
> +    ];
> +    maintainers = with maintainers; [ meator ];
> +    platforms = platforms.all;
> +  };

no worries. i also hadn't had it on my mind when reviewing and only stumbled over it in another pr.
