From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mktxp: init at 1.2.9
Date: Fri, 06 Dec 2024 14:08:45 +0000
Message-ID: <359136.rc1873395164@nixpkgs.nixlore.dev>
In-Reply-To: <359136.rc1862550323@nixpkgs.nixlore.dev>
References: <359136@nixpkgs.nixlore.dev> <359136.rc1862550323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359136#discussion_r1873395164
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    humanize
> +    texttable
> +    speedtest-cli
> +    waitress
> +    packaging
> +  ];
> +
> +  doCheck = false;

Force of habbit.
