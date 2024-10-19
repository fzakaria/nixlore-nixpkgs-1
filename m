From: "andreaippo" <andreaippo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes to tty after quick login
Date: Sat, 19 Oct 2024 18:29:21 +0000
Message-ID: <292980.c2424126254@nixpkgs.nixlore.dev>
In-Reply-To: <292980@nixpkgs.nixlore.dev>
References: <292980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292980#issuecomment-2424126254
X-GitHub-Login: andreaippo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OMG can't believe I haven't found this issue earlier! I've been struggling with this for months now.
> 
> My setup is opensuse Tumbleweed + KDE + Wayland, though, but I guess it doesn't matter, as the issue appears to be caused by SDDM.
> 
> I have the same symptoms and I could also ascribe it to "quick login". I have an 8 char user password which I can type quite fast, so I have to actually make a pause while typing it now, just to make sure my session starts properly.
> 
> I also have some occurrences of "not dropped to TTY but back to login manager" (although user password is correct).
> 
> At this point I dunno how much of this is nix specific, and how much is GDM/SDDM
> 
> EDIT: here's the thread I opened back then on the opensuse forums:
> 
> https://forums.opensuse.org/t/black-screen-after-entering-password-in-sddm-with-logs/176982/4
> 
> There's definitely something strange going on, which could affect any distro at this point (I guess?)

Hi folks, just wanted to report back after trying lightDM: I've only logged in once since installing it, but I typed in my password super fast and got catapulted into my DE, no crashes or anything. IMO it's 100% SDDM related.

Procedure I followed here:

https://en.opensuse.org/SDB:Change_Display_Manager
