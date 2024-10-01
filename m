From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamspeak_client: update pluginsdk
Date: Tue, 01 Oct 2024 17:25:05 +0000
Message-ID: <344608.rc1783234072@nixpkgs.nixlore.dev>
In-Reply-To: <344608.patch.8b13497049e1@nixpkgs.nixlore.dev>
References: <344608@nixpkgs.nixlore.dev> <344608.patch.8b13497049e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344608#discussion_r1783234072
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/server.nix b/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
> @@ -59,43 +59,9 @@ in stdenv.mkDerivation rec {
> [...]
>      license = licenses.unfreeRedistributable;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ arobyn gerschtli ];
>    };
>  }
> -
> -/*
> -License issues:

This was the same as in client.nix, so I dropped it and added the note above. But the license in `meta` is different, so for me it looks like the note is not necessary.
