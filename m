From: "bodby" <bodby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shantell-sans: init at 1.011
Date: Wed, 13 Nov 2024 09:03:42 +0000
Message-ID: <355623.c2472900970@nixpkgs.nixlore.dev>
In-Reply-To: <355623@nixpkgs.nixlore.dev>
References: <355623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355623#issuecomment-2472900970
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to quickly ask some questions somewhat related to this, since I couldn't find any resources:

- How do you build (not test) default.nix packages like this with `nix-build`? I did it with `pkgs = import <nixpkgs> {};` but I feel like there should be a way to test it without modifying anything.
- Do I need to rename the .ttf to get rid of the brackets in its name?

Sorry if this is the wrong place to ask; I don't really know where else to go.
