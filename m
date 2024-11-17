From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amneziawg-tools: init at 1.0.20240213
Date: Sun, 17 Nov 2024 20:28:15 +0000
Message-ID: <331582.c2481539716@nixpkgs.nixlore.dev>
In-Reply-To: <331582@nixpkgs.nixlore.dev>
References: <331582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331582#issuecomment-2481539716
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > @averyanalex anything left there you want to do before merging?
> > > 
> > > 
> > > New version just released (18.10.2024) with minor improvements, I will update.
> > > Also, what do you think about [#331582 (review)](https://github.com/NixOS/nixpkgs/pull/331582#pullrequestreview-2301345095)? Should "vanilla" systemd services work out of the box?
> > 
> > 
> > It would be nice if they did. Not everybody have fully nixos managed wg/awg configs.
> 
> If I add coreutils to PATH, systemd service starts without errors, but uses iptables on nftables system and doesn't work. I think this can be merged as is.

Nice, thank you!
