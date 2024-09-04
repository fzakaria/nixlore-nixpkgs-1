From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 04 Sep 2024 20:10:00 +0000
Message-ID: <337109.rc1744354751@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1744025903@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1744025903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1744354751
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,106 @@
> [...]
> +in
> +{
> +  meta = {
> +    doc = ./qbittorrent-nox.md;
> +    maintainers = with lib.maintainers; [ redhawk ];
> +  };
> +
> +  options.services.qbittorrent-nox = {

And I still disagree, just because the main qbittorrent package is named that and split into 3 packages does not mean this service should be named after it. If this service only works for qbittorrent nox it should be named after qbittorrent nox. It is HIGHLY relevant here, you are mistaken.
