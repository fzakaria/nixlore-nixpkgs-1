From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] nixos/regreet: Unclear NixOS rebuild failure wiith `regreetd` package.
Date: Mon, 30 Sep 2024 00:24:46 +0000
Message-ID: <344915.c2381727581@nixpkgs.nixlore.dev>
In-Reply-To: <344915@nixpkgs.nixlore.dev>
References: <344915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344915#issuecomment-2381727581
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my silence. I was preparing a [repo](https://github.com/shymega/nixos-flake-regreetd-example) which has two branches for working out where the issue is - but, I would _never_ have guessed it was Stylix.

It does appear to build now, thank you for the heads-up @aswan89! I think there's a lesson to be learned on my side here - cut down on dependencies.

I think we can close this as *Resolved*, given we've found a fix.
