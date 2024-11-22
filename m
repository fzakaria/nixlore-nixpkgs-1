From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Devicemapper is deprecated from docker ver. 25
Date: Fri, 22 Nov 2024 11:41:45 +0000
Message-ID: <332478.rc1853782774@nixpkgs.nixlore.dev>
In-Reply-To: <332478.patch.45d91c84c7a3@nixpkgs.nixlore.dev>
References: <332478@nixpkgs.nixlore.dev> <332478.patch.45d91c84c7a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332478#discussion_r1853782774
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -286,6 +286,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `davfs2`'s `services.davfs2.extraConfig` setting has been deprecated and converted to the free-form type option named `services.davfs2.settings` according to RFC42.
>  
> +- `docker` from ver. 25.x the device mapper driver has been deprecated and removed - https://docs.docker.com/storage/storagedriver/device-mapper-driver/ Therefore the `devicemapper` option have been removed from `virtualisation.docker.storageDriver`. Warning: changing the storage driver will cause any existing containers and images to become inaccessible.

This should be in the section for 25.05
