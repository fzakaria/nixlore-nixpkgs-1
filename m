From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Mon, 26 Aug 2024 15:58:56 +0000
Message-ID: <337109.rc1731461938@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1730426782@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1730426782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1731461938
X-GitHub-Login: misuzu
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

> Where does this doc file go? Can I just inline it?

`./qbittorrent-nox.md` here means `nixos/modules/services/torrent/qbittorrent-nox.md`
