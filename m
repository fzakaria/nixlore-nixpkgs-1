From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: 8.0 -> 8.2
Date: Mon, 04 Mar 2024 07:47:06 +0000
Message-ID: <293073.rc1510707734@nixpkgs.nixlore.dev>
In-Reply-To: <293073.patch.4b3ee81a171e@nixpkgs.nixlore.dev>
References: <293073@nixpkgs.nixlore.dev> <293073.patch.4b3ee81a171e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293073#discussion_r1510707734
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -11,6 +11,7 @@
>  , qtbase
>  , quazip
>  , extra-cmake-modules
> +, testers

don't want to block on this, but I guess we don't need to include testers if we're not using `testVersion` mentioned earlier... otherwise all good
