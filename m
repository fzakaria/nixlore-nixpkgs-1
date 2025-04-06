From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 07:24:59 +0000
Message-ID: <396168.c2781282362@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2781282362
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd prefer if this would sit in a downstream branch until at least we have something working.
> 
> Yeah, that's sort of what's going on until things hit upstream.
> 
> > All these global options in there are enabling support for something that's tested somehow, and this is not.
> 
> At least for systemd, it is tested. I can test these more once I have more progress on this.

There's neither a NixOS test, not documentation on how to test it manually. It's even unclear if this simply bricks existing NixOS machines if they enable the option and switch to a new configuration. Hence the request to do some more development before reconsidering merging this.

I'm not saying this shouldn't land at some point, but there's no pressure to land it *now* (it won't be too hard to rebase things in the meantime if there are changes in nixpkgs, and you don't need unconditional changes in basic packages causing a lot of rebuilds yet either).
