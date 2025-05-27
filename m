From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Tue, 27 May 2025 16:47:17 +0000
Message-ID: <411459.rc2109688884@nixpkgs.nixlore.dev>
In-Reply-To: <411459.patch.837cff79ca79@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev> <411459.patch.837cff79ca79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459#discussion_r2109688884
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
> @@ -74,27 +195,25 @@ let
> [...]
>          mccartykim
> +        philiptaron
>        ];
>      };
>    };
> -
> -  withPlugins = throw ''
> -    llm.withPlugins was confusing to use and has been removed.

👍🏻 I'm in favor of seeing this come back.
