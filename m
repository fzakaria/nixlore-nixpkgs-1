From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: add incus-only vm and container images
Date: Sat, 10 Aug 2024 17:55:59 +0000
Message-ID: <333730.c2282227102@nixpkgs.nixlore.dev>
In-Reply-To: <333730@nixpkgs.nixlore.dev>
References: <333730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333730#issuecomment-2282227102
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm happy to help keep LXD going - I don't think I've got all the skills required to carry it on my own, but I'll give it a shot, and perhaps a ping when things are changing in Incus might help? 🙂
> 
> 
> 
> The LXD module is likely already missing Incus improvements and fixes. I have not been adding them along with Incus and have not seen anybody else do so either. AFAIK LXD is still at the same point as when I forked the Incus modules. It’s enough work to keep two releases of Incus happy. 
> 
> 
> 
> Honestly I can’t imagine many people are still using the nixos LXD. Since LXD cannot access the LXC image server it makes little sense outside of users of Ubuntu, and those users are running LXD on Ubuntu. I know there was an effort to add a Canonical third party distro image server, but last I’d seen a couple months ago that hadn’t progressed. That had left users with having to build manually anything besides Ubuntu, which means an even smaller pool of users motivated enough to stick with LXD. 

The Canonical image server is up and running and has been for a couple of months now - so everything is still working pretty well. I for one use it daily, as do a few others I know. I'll try to encourage some other folks to help out, too.
