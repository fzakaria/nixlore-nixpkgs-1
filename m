From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Wed, 13 Nov 2024 04:43:12 +0000
Message-ID: <287923.rc1839383482@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r1839383482
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -93,5 +93,7 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2Plus;
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ Anton-Latukha kashw2 ];
> +    mainProgram = "qbittorrent"

change no longer needed on master when rebased :)
