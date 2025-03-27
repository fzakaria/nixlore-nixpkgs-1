From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enlightenment session missing in GDM
Date: Thu, 27 Mar 2025 19:02:20 +0000
Message-ID: <369335.c2759128651@nixpkgs.nixlore.dev>
In-Reply-To: <369335@nixpkgs.nixlore.dev>
References: <369335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369335#issuecomment-2759128651
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you enabled enlightenment in your configuration?
> 
>     services.xserver.desktopManager.enlightenment.enable = true;
> 
> I encountered another issue: GDM is failing to start the X server. It happens with every window manager I try, including enlightenment, jwm, awesome, icewm, and windowmaker.

Hi @romildo ,
After doing that the enlightenment session appears under GDM, but once selected as soon as the first enlightenment dialog (configure keyboard) appears on the screen neither my keyboard nor my mouse (both bluetooh) work so I can't test anything.
