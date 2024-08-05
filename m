From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betterbird not minimizing to system tray
Date: Mon, 05 Aug 2024 13:07:07 +0000
Message-ID: <268383.c2269035888@nixpkgs.nixlore.dev>
In-Reply-To: <268383@nixpkgs.nixlore.dev>
References: <268383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268383#issuecomment-2269035888
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you using wayland? If so, minimize to tray isn't supported, see [Betterbird/thunderbird-patches#279](https://github.com/Betterbird/thunderbird-patches/issues/279).
> 
> Try forcing X11 with `MOZ_ENABLE_WAYLAND=0 betterbird` and seeing if that changes anything.

Ah, interesting. It does work when I logged out of Wayland and back into X11.

Very odd though because on my Arch system I use Wayland as well, but it works just fine. I suppose the betterbird AUR maintainer must've added a similar environment variable as a workaround.

I'll have to try this solution later to see if I can get it working.
