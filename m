From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot build cabal-install
Date: Wed, 14 Aug 2024 01:57:35 +0000
Message-ID: <333921.c2287688103@nixpkgs.nixlore.dev>
In-Reply-To: <333921@nixpkgs.nixlore.dev>
References: <333921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333921#issuecomment-2287688103
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds for me that way too.

If it builds for you directly from Nixpkgs, but not in your own nixos config, it is likely that you have some sort of overlay or modification in your own config that is changing something in `haskellPackages`.

I'm going to go ahead and close this issue, since it doesn't seem like a problem in Nixpkgs, but I'd urge you to post your problem on https://discourse.nixos.org/.  Make sure to include your full NixOS config, since none of the snippets you've posted so far seem obviously suspicious.
