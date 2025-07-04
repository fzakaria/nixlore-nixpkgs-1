From: "backtail" <backtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Midisnoop
Date: Fri, 04 Jul 2025 08:02:27 +0000
Message-ID: <421914.c3034902002@nixpkgs.nixlore.dev>
In-Reply-To: <421914@nixpkgs.nixlore.dev>
References: <421914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421914#issuecomment-3034902002
X-GitHub-Login: backtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be clear, I wrote this midisnoop nix script to 1. learn how to write nix and 2. maybe contribute something useful for once. So that's why it's full of mistakes, I guess.

> We welcome new contributors of new packages to Nixpkgs, arguably the greatest software database known. However, each new package comes with a cost for the maintainers, Continuous Integration, caching servers and users downloading Nixpkgs.
> 
> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
> 
> Is the software actively maintained upstream?
> 
> (adapted from https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package)

I agree that it is indeed a very small niche. I can at least say that there is a minimum of 2 people at my company that would be happy to use midisnoop via nixpkgs. It also would facilitate setting up work computers for new employees. 

> > I wanted to ressurect it, because I use it at work and I want to migrate to NixOS
> 
> If the package turns out unsuitable for Nixpkgs, it's still as easy to maintain it in your own config. I personally host my forks of suckless tools and a couple of patched programs (https://codeberg.org/acidbong/nixos/src/branch/master/pkgs, `pkgs/neovim` and `pkgs/librewolf` are just configured wrappers)

That is the way to deal with this then, thanks for the suggestion!
