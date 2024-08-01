From: "lpchaim" <lpchaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Emudeck
Date: Thu, 01 Aug 2024 13:17:38 +0000
Message-ID: <282130.c2263020054@nixpkgs.nixlore.dev>
In-Reply-To: <282130@nixpkgs.nixlore.dev>
References: <282130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282130#issuecomment-2263020054
X-GitHub-Login: lpchaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, their approach sounds extremely tough to fit into the nix way of doing things, if it's feasible at all. 

In the meantime for the folks who stumble upon this, [RetroDeck](https://retrodeck.net/) might be worth a shot. It's a WIP alternative of sorts which just distributes a flatpak. I haven't personally tested it, but it should work as is.

Edit: As for emudeck itself, I'm wondering if an arch distrobox would work as a stopgap measure at least since iirc it pretty much just pulls from the repos and sets up some dotfiles and whatnot. Not that I'm trying to suggest that's even close to a nixpkgs-worthy solution, of course.
