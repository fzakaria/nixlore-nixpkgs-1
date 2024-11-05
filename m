From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Tue, 05 Nov 2024 22:47:24 +0000
Message-ID: <348427.c2458295782@nixpkgs.nixlore.dev>
In-Reply-To: <348427@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#issuecomment-2458295782
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the upstream issue:
> 
> 
> 
> > Avalonia [currently reads Xft.dpi value from XRDB](https://github.com/AvaloniaUI/Avalonia/blob/7a7bee4cb4fa054d6780acb3b9138b822c3152dc/src/Avalonia.X11/Screens/X11Screens.Scaling.cs#L58-L61), which is the only thing we can do since WM/DE authors simply refuse to provide accurate per-monitor scaling information for X11 apps.
> 
> 
> 
> It seems like we're reproducing this logic.  I don't understand why it's not working out of the box.
> 
> 
> 
> 

The issue is really strange, it does sound like this should be things that upstream should be and already is doing. Perhaps it has to do with XWayland, and how different DEs handle scaling with X11 apps running in XWayland.
