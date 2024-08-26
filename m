From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Mon, 26 Aug 2024 18:59:42 +0000
Message-ID: <337109.rc1731680475@nixpkgs.nixlore.dev>
In-Reply-To: <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1731680475
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,124 @@
> [...]
> +      services.qbittorrent-nox = {
> +        description = "qBittorrent-nox service";
> +        documentation = [ "man:qbittorrent-nox(1)" ];
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +
> +        serviceConfig = {
> +          Type = "simple";

```suggestion

```
This is the default: https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Type=
