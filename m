From: "maxbol" <maxbol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd can't find stdlib headers when run in darwin stdenv
Date: Sat, 09 Nov 2024 15:06:58 +0000
Message-ID: <354768.c2466251315@nixpkgs.nixlore.dev>
In-Reply-To: <354768@nixpkgs.nixlore.dev>
References: <354768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354768#issuecomment-2466251315
X-GitHub-Login: maxbol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this works for me. I just simply didn't know I was supposed to do that, hehe. Huge thanks!

Sidenote: At some point I want to create some kind of repository with a bunch of boilerplate devshells for different environments and programming languages. I think it's one of the things that is unneccessarily hard to google. All these little quirks and extras necessary to get pretty standard functionality in place when using nix as a dev environment can be infuriating.
