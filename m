From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Wed, 28 May 2025 14:15:36 +0000
Message-ID: <411459.rc2112035344@nixpkgs.nixlore.dev>
In-Reply-To: <411459.rc2109688884@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev> <411459.rc2109688884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459#discussion_r2112035344
X-GitHub-Login: DieracDelta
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

I'm not privy to the history (and it's a bit difficult to search for). This seems like a great addition, why was it previously removed?
