From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Wed, 14 Aug 2024 19:42:48 +0000
Message-ID: <334482.rc1717467528@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1716488111@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1716488111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1717467528
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,304 @@
> [...]
> +          curl
> +        ];
> +
> +        script = ''
> +          set -eu
> +
> +          git -C ${cfg.nixpkgsClone.cloneDir} fetch
> +          curl http://localhost:3000/update

oops, this is a remnant of me trying to use this guy's fork https://github.com/PatrickDaG/pr-tracker

I will get rid of it
