From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Create qbittorrent-nox service
Date: Mon, 29 Jan 2024 15:55:58 +0000
Message-ID: <279716.rc1469810507@nixpkgs.nixlore.dev>
In-Reply-To: <279716.patch.793e45463a62@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev> <279716.patch.793e45463a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716#discussion_r1469810507
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +          openFirewall = mkOption {
> +            default = false;
> +            type = types.bool;
> +            description = lib.mdDoc ''
> +              Whether to open the firewall for the ports in
> +              {option}`services.qbittorrent-nox.torrenting.port`.
> +            '';

There's only one port in that option

```suggestion
            description = lib.mdDoc ''
              Whether to open the firewall for
              {option}`services.qbittorrent-nox.torrenting.port`.
            '';
```
