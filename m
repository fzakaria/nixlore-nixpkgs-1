From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Fri, 07 Mar 2025 12:42:05 +0000
Message-ID: <387625.r2667103778@nixpkgs.nixlore.dev>
In-Reply-To: <387625@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#pullrequestreview-2667103778
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit sad we're here :( I'd like to see a module, but the flake this is based on does a lot of things very... oddly, and this copies a lot of the issues. I've pointed some of the more egregious ones out, but this is quickly becoming me just rewriting the module through a review.

I separately spent a bunch of time trying to create a PR against the flake to fix it first, only to give up and [write a separate module from scratch](https://gitea.tlater.net/tlaternet/tlaternet-server/src/branch/master/modules/crowdsec/default.nix) (also not quite there yet, I was still working on getting the whitelists and stuff to properly work, and then wanted to generalize to make sure I cover more use cases). I wouldn't like to see this land in its current state, since it will be quite difficult to fix this without breaking compatibility, and I'd rather not be stuck maintaining an out-of-tree module forever.

Of course, now you've already put a lot of work into this, too, and the general community's priorities exceed my own, so my 2c probably don't ultimately count for much. But boy does this do a lot of needlessly hacky things.
