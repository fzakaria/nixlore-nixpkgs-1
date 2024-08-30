From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Fri, 30 Aug 2024 13:53:14 +0000
Message-ID: <337109.rc1738721144@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1738413519@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1738413519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1738721144
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,102 @@
> [...]
> +          User = cfg.user;
> +          Group = cfg.group;
> +
> +          ExecStart = "${cfg.package}/bin/qbittorrent-nox --webui-port=${toString cfg.port}";
> +
> +          IOSchedulingClass = "idle";
> +          IOSchedulingPriority = "7";
> +

Like all scheduling, either massive or no changes. But it seems like a nice to have.
