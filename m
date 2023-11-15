From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: add missing gstreamer dependencies
Date: Wed, 15 Nov 2023 19:00:27 +0000
Message-ID: <267722.rc1394654839@nixpkgs.nixlore.dev>
In-Reply-To: <267722@nixpkgs.nixlore.dev>
References: <267722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267722#discussion_r1394654839
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice-gtk/default.nix b/pkgs/development/libraries/spice-gtk/default.nix
> @@ -89,16 +88,18 @@ stdenv.mkDerivation rec {
>      python3.pkgs.pyparsing
>      python3.pkgs.six
>      vala
> -    wrapGAppsHook

But does it break virt-manager if you drop this? This is all that is essentially needed for sound support in spicy.
