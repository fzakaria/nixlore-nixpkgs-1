From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.kanagawa: init at 1.0.0
Date: Wed, 12 Mar 2025 21:59:20 +0000
Message-ID: <389296.rc1992356194@nixpkgs.nixlore.dev>
In-Reply-To: <389296.patch.aaba589863f4@nixpkgs.nixlore.dev>
References: <389296@nixpkgs.nixlore.dev> <389296.patch.aaba589863f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389296#discussion_r1992356194
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -957,6 +957,24 @@ in rec {
>        maintainers = with maintainers; [ o0th ];
>      };
>    };
> +  kanagawa = mkTmuxPlugin rec {
> +    pluginName = "kanagawa";
> +    version = "1.0.0";

also, as there is no official release, the version should be `0-unstable-$(date of last commit)`
