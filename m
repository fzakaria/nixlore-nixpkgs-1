From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Mon, 26 Aug 2024 18:33:25 +0000
Message-ID: <337109.rc1731650049@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1730426782@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1730426782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1731650049
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,108 @@
> [...]
> +      };
> +    };
> +
> +    users.groups = lib.mkIf (cfg.group == "qbittorrent-nox") {
> +      qbittorrent-nox = { gid = GID; };
> +    };
> +  };
> +}

waiting on final approval to write docs now.
