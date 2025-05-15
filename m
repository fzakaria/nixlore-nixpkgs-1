From: "caryoscelus" <caryoscelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cataclysm-bn-git: init at 551c7279dafe1d283c3ef2779cb335b855e6bc59
Date: Thu, 15 May 2025 01:10:55 +0000
Message-ID: <350460.rc2089984508@nixpkgs.nixlore.dev>
In-Reply-To: <350460.rc1834875127@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev> <350460.rc1834875127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460#discussion_r2089984508
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/bn-git.nix b/pkgs/games/cataclysm-dda/bn-git.nix
> @@ -0,0 +1,38 @@
> [...]
> +    meta = common.meta // {
> +      maintainers = with lib.maintainers;
> +      common.meta.maintainers ++ [ rardiol ];
> +    };
> +  });
> +in
> +
> +attachPkgs pkgs self

not sure what you mean.. it does work for me and replacing with `attachPkgs pkgs self desktopFilePath` makes build break
