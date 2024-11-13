From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shantell-sans: init at 1.011
Date: Wed, 13 Nov 2024 09:05:45 +0000
Message-ID: <355623.c2472905295@nixpkgs.nixlore.dev>
In-Reply-To: <355623@nixpkgs.nixlore.dev>
References: <355623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355623#issuecomment-2472905295
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you build (not test) default.nix packages like this with `nix-build`? I did it with `pkgs = import <nixpkgs> {};` but I feel like there should be a way to test it without modifying anything.

At project root of this repository, run `nix-build -A foo`

> Do I need to rename the .ttf to get rid of the brackets in its name?

Not sure, sorry. You should try locally to see if programs pick up this font correctly, I think
