From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma: make options work for 23.11 state
Date: Tue, 16 Apr 2024 13:34:33 +0000
Message-ID: <304556.rc1567374366@nixpkgs.nixlore.dev>
In-Reply-To: <304556.rc1567369229@nixpkgs.nixlore.dev>
References: <304556@nixpkgs.nixlore.dev> <304556.rc1567369229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304556#discussion_r1567374366
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -777,7 +777,12 @@ in {
>                      default = if lib.versionOlder config.system.stateVersion "24.05"
>                                then "${httpConf.scheme}://${httpConf.host}:${builtins.toString httpConf.port}/media/"
>                                else null;
> -                    description = mdDoc ''

I added them back :woman_shrugging:
