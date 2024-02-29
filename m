From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: 1.5.28 -> 1.5.29
Date: Thu, 29 Feb 2024 09:02:14 +0000
Message-ID: <277423.rc1507234741@nixpkgs.nixlore.dev>
In-Reply-To: <277423.rc1493858327@nixpkgs.nixlore.dev>
References: <277423@nixpkgs.nixlore.dev> <277423.rc1493858327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277423#discussion_r1507234741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -154,6 +146,7 @@ stdenv.mkDerivation rec {
>      isocodes
>      json-glib
>      libnotify
> +    libdbusmenu-gtk3

Looking at https://github.com/ibus/ibus/commit/8923456a5d924c640e70e3755ea60aea84246910, I guess we have to keep it for now.
