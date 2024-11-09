From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] Recurse into python313Packages
Date: Sat, 09 Nov 2024 03:31:05 +0000
Message-ID: <354627.c2466017930@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627#issuecomment-2466017930
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding numpy2, when will we update it? Since python313 package set adopts numpy2 by default, I think it would be a good idea to bump it here to avoid confusion.

I have a few fixes and here is my local hydra evaluation as of about a week ago.
I'm a little concerned about jax, but the rest looks good.

Diff:
https://github.com/NixOS/nixpkgs/compare/master...natsukium:nixpkgs:numpy2

Hydra evaluation report:
https://gist.github.com/natsukium/e4362b577d41ac8f8b7962446c0c4c44
