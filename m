From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide/nixos: remove `with lib;` part 7
Date: Mon, 30 Dec 2024 15:29:35 +0000
Message-ID: <337799.rc1899622303@nixpkgs.nixlore.dev>
In-Reply-To: <337799.patch.771f010d523b@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev> <337799.patch.771f010d523b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799#discussion_r1899622303
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
> @@ -64,45 +63,45 @@ in
> [...]
> -                defaultText = options.literalExpression "\${config.services.rss-bridge.dataDir}/cache/";
> +                defaultText = lib.literalExpression "\${config.services.rss-bridge.dataDir}/cache/";
>                };
>              };
>            };
>          };
> -        example = options.literalExpression ''
> +        example = lib.literalExpression ''

these lines were done by hand.
