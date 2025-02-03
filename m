From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-drivers: 4.11.3 -> 4.12.1
Date: Mon, 03 Feb 2025 23:14:49 +0000
Message-ID: <378627.c2632390689@nixpkgs.nixlore.dev>
In-Reply-To: <378627@nixpkgs.nixlore.dev>
References: <378627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378627#issuecomment-2632390689
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I guess a manual updater would need to be used here, but I also think this seems like a bigger issue and I don't know if it makes sense to fix it in this single instance. Sadly I couldn't find related issues yet (my biggest struggle with nix :D).

For me, it'd be okay if we created a specific Issue for discussion/support in order to set up Update Scripts, and just do the version update here for now.

Ever since tuxedocomputers melted together several drivers into this one project I've also had re-evaluation of the nixos hardware module ( https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/tuxedo-drivers.nix ) nagging in the back of my head too, so probably wouldn't hurt to organize a bit.
