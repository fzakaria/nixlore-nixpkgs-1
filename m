From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Mon, 22 Jul 2024 11:21:50 +0000
Message-ID: <308854.c2242718711@nixpkgs.nixlore.dev>
In-Reply-To: <308854@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#issuecomment-2242718711
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > 4.3.7.6627 doesn't work for me - just silently exits
> > 
> > 
> > If you're on Wayland, does your compositor support XWayland?
> 
> Yes, it does. I'm using Gnome/Wayland and have no problems running X applications.

Got it running with QT_QPA_PLATFORM=xcb (was set to "wayland" by default on my system).
