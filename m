From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: replace `rec {}` with `finalAttrs` & make overriding possible
Date: Wed, 14 Feb 2024 03:10:28 +0000
Message-ID: <288463.c1943018637@nixpkgs.nixlore.dev>
In-Reply-To: <288463@nixpkgs.nixlore.dev>
References: <288463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288463#issuecomment-1943018637
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy 

https://github.com/NixOS/nixpkgs/blob/89653a03e0915e4a872788d10680e7eec92f8600/pkgs/development/interpreters/ruby/default.nix#L27

https://github.com/NixOS/nixpkgs/blob/89653a03e0915e4a872788d10680e7eec92f8600/pkgs/development/interpreters/ruby/default.nix#L281-L285

By `Gems` I mean the constructed gemset (L281-L285) uses `self` (L27) as the Ruby interpreter. I'm not quite sure about the mechanics of `makeOverriable`, but as far as my experiment goes, using override to create a new Ruby won't effect the old one captured by gemset, i.e. Ruby and gemset are out of sync after override.
