From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyperv-guest: drop fb_hyperv in favor of drm_hyperv
Date: Tue, 14 Jan 2025 16:41:59 +0000
Message-ID: <372743.c2590507652@nixpkgs.nixlore.dev>
In-Reply-To: <372743@nixpkgs.nixlore.dev>
References: <372743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372743#issuecomment-2590507652
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the force-push to https://github.com/NixOS/nixpkgs/compare/54543884d9965bbf2e66c87fc075cf01d953877c..94e1e0a173482a65bb1a6ca86e95b4265c9e2bc4 has picked up a bunch of changes that weren't meant to be there?

Those are changes from master, which I rebased on.

> However, after logging in then rebooting, on subsequent reboots, clicking the ">" login button or pressing Enter at the login prompt shows the black KDE loading screen briefly, before swapping to tty1; the desktop never loads. Pressing Alt+F7 loads a systemd log that ends at [  OK  ] Started Session 2 of User root.

Plasma is not designed to run as root, please test as a non-root user.
