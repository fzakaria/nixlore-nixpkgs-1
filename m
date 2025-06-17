From: "imxade" <imxade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing portals if autologin enabled
Date: Tue, 17 Jun 2025 09:00:23 +0000
Message-ID: <411781.c2979533586@nixpkgs.nixlore.dev>
In-Reply-To: <411781@nixpkgs.nixlore.dev>
References: <411781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411781#issuecomment-2979533586
X-GitHub-Login: imxade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [@TornaxO7](https://github.com/TornaxO7) Since enabling COSMIC sets the required XDG options, I suggest commenting out all XDG-related options in your config for now.
> 
> Hm... that would hurt because my editor depends on a custom config. I'd avoid that if possible.

I mean just to check if thats the cause, re-enable it later

> 
> > and that XDG_RUNTIME_DIR is set to COSMIC.
> 
> it's set to `/run/user/1000`

thats right it was a typo from my side, it should be  XDG_CURRENT_DESKTOP not runtime dir (fixed it now)
