From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] adguard-exporter: init at 0-unstable-2020-11-07, add service
Date: Sun, 26 May 2024 13:03:54 +0000
Message-ID: <314291.rc1615192656@nixpkgs.nixlore.dev>
In-Reply-To: <314291.patch.c03da5499593@nixpkgs.nixlore.dev>
References: <314291@nixpkgs.nixlore.dev> <314291.patch.c03da5499593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314291#discussion_r1615192656
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -829,6 +829,7 @@
>    ./services/misc/xmrig.nix
>    ./services/misc/zoneminder.nix
>    ./services/misc/zookeeper.nix
> +  ./services/monitoring/adguard-exporter.nix

This should be removed
