From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 04 Sep 2024 15:39:25 +0000
Message-ID: <337109.rc1744026939@nixpkgs.nixlore.dev>
In-Reply-To: <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1744026939
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  options.services.qbittorrent-nox = {
> +    enable = lib.mkEnableOption "qBittorrent-nox headless";
> +
> +    dataDir = lib.mkOption {
> +      type = lib.types.path;
> +      default = "/var/lib/qbittorrent-nox";
> +      description = "The directory where qBittorrent-nox stores its data files.";

```suggestion
      description = "The directory where qBittorrent stores its data files.";
```
