From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 28 Aug 2024 17:24:01 +0000
Message-ID: <337109.rc1735048779@nixpkgs.nixlore.dev>
In-Reply-To: <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1735048779
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.md b/nixos/modules/services/torrent/qbittorrent-nox.md
> @@ -0,0 +1,17 @@
> +# qBittorrent-nox {#module-services-torrent-qbittorrent-nox}
> +
> +qBittorrent-nox is available as a standalone package as `qbittorrent-nox`, it can be installed to test the program before setting up the service.
> +
> +## Configuration {#module-services-torrent-qbittorrent-nox-configuration}
> +

```suggestion
```

This can be removed to avoid one-entry "Table of Contents"

You can also build the manual and look at it: `NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux`
