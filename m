From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86-video-nouveau: unpin and update to fix missing function
Date: Fri, 27 Dec 2024 23:11:38 +0000
Message-ID: <368476.rc1898743082@nixpkgs.nixlore.dev>
In-Reply-To: <368476.rc1898345371@nixpkgs.nixlore.dev>
References: <368476@nixpkgs.nixlore.dev> <368476.rc1898345371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368476#discussion_r1898743082
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -3138,11 +3138,11 @@ self: with self; {
> [...]
> -    version = "3ee7cbca8f9144a3bb5be7f71ce70558f548d268";
> +    version = "1.0.18";
>      builder = ./builder.sh;
>      src = fetchurl {
> -      url = "https://gitlab.freedesktop.org/xorg/driver/xf86-video-nouveau/-/archive/3ee7cbca8f9144a3bb5be7f71ce70558f548d268/xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268.tar.bz2";
> -      sha256 = "0rhs3z274jdzd82pcsl25xn8hmw6i4cxs2kwfnphpfhxbbkiq7wl";
> +      url = "mirror://xorg/individual/driver/xf86-video-nouveau-1.0.18.tar.xz";
> +      sha256 = "1z9bqfr81w2ahq2vyphgjbl0ffxndrpxb4mqqly76srjcj7d6ap8";

Whoops, I must have missed that when I cherry-picked the changes after running `./update.py`!

I'm away from my computer for the next few days, but I think there's a way to recommend an arbitrary change on GitHub and I'll accept it. You can see the `tarballs.list` change before I force-pushed it to remove the other updates that caused rebuilds.
