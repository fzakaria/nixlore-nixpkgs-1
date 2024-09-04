From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 04 Sep 2024 16:33:09 +0000
Message-ID: <337109.rc1744100805@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1744025903@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1744025903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1744100805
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

No, qbittorrent is a completely different beast. I do not believe you can run it headless like you can with the webui.
