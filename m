From: "Leptopoda" <Leptopoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: applet-window-buttons: update for KDE 6
Date: Sun, 02 Jun 2024 05:58:33 +0000
Message-ID: <294478.c2143711544@nixpkgs.nixlore.dev>
In-Reply-To: <294478@nixpkgs.nixlore.dev>
References: <294478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294478#issuecomment-2143711544
X-GitHub-Login: Leptopoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was able to get it running with:
> >
> 
> > Which can later be included like any other package `(kdePackages.callPackage ./applet-window-buttons.nix { })`. I'm new to nix and not sure if I did everything right (I also had issues using fetchGitHub) but I'll try to upsream this in the coming days.
> 
> Good stuff! I'm also quite new to nix and appreciate the effort you went through to make this module. It works for me with the exception of it always defaulting to "Always Visible" even when "visibility" is set to anything else in Plasma-Manager with overrideConfig enabled. Likely an issue with plasma-manager, but I'm not 100% sure.
> 

I too have this issue and hope that I'll get it fixed soon. Once I have more time and everything is working ok I'll make a PR to get it fixed upstream
