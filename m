From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 18 May 2025 15:16:17 +0000
Message-ID: <287923.rc2094552778@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc2094539029@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc2094539029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r2094552778
X-GitHub-Login: MOZGIII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1094,6 +1094,7 @@ in
>    public-inbox = handleTest ./public-inbox.nix { };
>    pufferpanel = handleTest ./pufferpanel.nix { };
>    pulseaudio = discoverTests (import ./pulseaudio.nix);
> +  qbittorrent = handleTest ./qbittorrent.nix { };

Please note I'm not the author of this PR. I'm just following along the conversation here a bit :) Good pointers for whoever will be address it though.
