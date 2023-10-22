From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.weechat-matrix: Fix compatibility with matrix-nio 0.21
Date: Sun, 22 Oct 2023 08:10:59 +0000
Message-ID: <261755.rc1367859325@nixpkgs.nixlore.dev>
In-Reply-To: <261755.patch.afb006fef632@nixpkgs.nixlore.dev>
References: <261755@nixpkgs.nixlore.dev> <261755.patch.afb006fef632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261755#discussion_r1367859325
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
> @@ -22,22 +22,32 @@ let
>      python-magic
>    ]);
>  
> +  owner = "poljar";
> +  repo = "weechat-matrix";

There's very little to be gained from having these in variables, and it adds overhead when reading the code.
