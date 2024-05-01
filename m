From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add nextcloud-update-db.service, nextcloud-cron isn't oneshot
Date: Wed, 01 May 2024 18:10:01 +0000
Message-ID: <308291.rc1586589878@nixpkgs.nixlore.dev>
In-Reply-To: <308291.rc1586346549@nixpkgs.nixlore.dev>
References: <308291@nixpkgs.nixlore.dev> <308291.rc1586346549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308291#discussion_r1586589878
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -997,7 +998,6 @@ in {
>            after = [ "nextcloud-setup.service" ];
>            environment.NEXTCLOUD_CONFIG_DIR = "${datadir}/config";
>            serviceConfig = {
> -            Type = "oneshot";

Not sure if that makes that much of a difference, but done :)
