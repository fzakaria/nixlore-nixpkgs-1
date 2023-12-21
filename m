From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cacheyou: remove
Date: Thu, 21 Dec 2023 06:54:51 +0000
Message-ID: <275771.rc1433621580@nixpkgs.nixlore.dev>
In-Reply-To: <275771.patch.7d1f2d40afac@nixpkgs.nixlore.dev>
References: <275771@nixpkgs.nixlore.dev> <275771.patch.7d1f2d40afac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275771#discussion_r1433621580
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -77,6 +77,7 @@ mapAliases ({
>    bt_proximity = bt-proximity; # added 2021-07-02
>    BTrees = btrees; # added 2023-02-19
>    carrot = throw "carrot has been removed, as its development was discontinued in 2012"; # added 2022-01-18
> +  cacheyou = throw "cacheyou has been removed, as it was no longer used for the only consumer pdm"; # added 2023-12-21

cac sort before car ?
