From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: fix support for input methods
Date: Fri, 08 Dec 2023 22:01:47 +0000
Message-ID: <272972.c1847897077@nixpkgs.nixlore.dev>
In-Reply-To: <272972@nixpkgs.nixlore.dev>
References: <272972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272972#issuecomment-1847897077
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sadly, it also doesn't work for me in xfce...
> 
> :/ It's a bit outdated, but can you try #260871?

I also tried it and `fcitx5` also work in this version!

I have been playing with the current .nix file a little bit, the only thing that make `fcitx5` not working is the `-i` flag of `env` which make all the environment variable empty. Maybe I think it can further protect user's privacy. And `NIX_PROFILES` is necessary for `fcitx5` to work.
