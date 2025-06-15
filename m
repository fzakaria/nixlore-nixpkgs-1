From: "imxade" <imxade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing portals if autologin enabled
Date: Sun, 15 Jun 2025 15:36:10 +0000
Message-ID: <411781.c2974095028@nixpkgs.nixlore.dev>
In-Reply-To: <411781@nixpkgs.nixlore.dev>
References: <411781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411781#issuecomment-2974095028
X-GitHub-Login: imxade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you expand on how cosmic portal can/should depend on the greeter?

 maybe we can include a session variable for XDG_CURRENT_DESKTOP within [desktopManager.cosmic](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/desktop-managers/cosmic.nix)
