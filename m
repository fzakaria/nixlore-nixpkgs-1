From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing portals if autologin enabled
Date: Sun, 15 Jun 2025 21:18:16 +0000
Message-ID: <411781.c2974697003@nixpkgs.nixlore.dev>
In-Reply-To: <411781@nixpkgs.nixlore.dev>
References: <411781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411781#issuecomment-2974697003
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the portal start if you add the following to your NixOS Configuration file?
> 
> {
>   environment.variables.XDG_CURRENT_DESKTOP = "COSMIC";
> }

No, the portals are still not available after adding this. However, now `echo $XDG_CURRENT_DESKTOP` is printing `COSMIC` now.
