From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing portals if autologin enabled
Date: Sun, 15 Jun 2025 15:39:31 +0000
Message-ID: <411781.c2974102119@nixpkgs.nixlore.dev>
In-Reply-To: <411781@nixpkgs.nixlore.dev>
References: <411781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411781#issuecomment-2974102119
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you expand on how cosmic portal can/should depend on the greeter?
> 
> I was thinking of including a session variable for XDG_CURRENT_DESKTOP within desktopManager.cosmic

If that's the issue, it should go in as `pkgs.cosmic-session.env.XDG_CURRENT_DESKTOP`.

But let's wait for OP to confirm it.
