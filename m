From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Tue, 25 Mar 2025 06:25:58 +0000
Message-ID: <359533.c2750213973@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2750213973
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of this, you may prefer [`envfs`](https://github.com/Mic92/envfs?tab=readme-ov-file#installation-in-nixos) ?

Actucally I don't think I would. This requires something extra to be pulled into my config and I already have enough of these.

Also from a quick look, it populates unneeded things and I'd like to keep links/modifications like these at a minimum. 

But it's a great suggestion and I will keep this project in mind in case I have a use for it in the future.
