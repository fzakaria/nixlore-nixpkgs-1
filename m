From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 18 May 2025 15:23:52 +0000
Message-ID: <287923.rc2094554527@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc2094539029@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc2094539029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r2094554527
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

Btw, it kinda looks like it would be enough - see https://github.com/fsnkty/nixpkgs/blob/ae375e942eef10c579ac274e503da4dc50d9629c/nixos/tests/all-tests.nix#L170
