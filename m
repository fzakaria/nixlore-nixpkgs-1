From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-updater: errors don't crash script
Date: Fri, 20 Dec 2024 07:15:00 +0000
Message-ID: <366629.rc1893558739@nixpkgs.nixlore.dev>
In-Reply-To: <366629.patch.32a0baebc65c@nixpkgs.nixlore.dev>
References: <366629@nixpkgs.nixlore.dev> <366629.patch.32a0baebc65c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366629#discussion_r1893558739
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
> @@ -127,7 +146,7 @@ def get_update(
>          config: FetchConfig,
>          # TODO: implement support for adding/updating individual plugins
>          to_update: list[str] | None,
> -    ):
> +        ):

Could you run `ruff format` please?
