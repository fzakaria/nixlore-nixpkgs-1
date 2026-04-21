From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `pkgs.lua` resolve to lua 5.2.4 instead of a more modern version
Date: Tue, 21 Apr 2026 21:25:25 +0000
Message-ID: <323083.c4291904086@nixpkgs.nixlore.dev>
In-Reply-To: <323083@nixpkgs.nixlore.dev>
References: <323083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323083#issuecomment-4291904086
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lua` is` more discoverable than `lua5_2` and if you just want a REPL, the version wont matter much. 
Breaking backwards compatibility by removing the alias requires a clear win and here it's not the case. The original question was why `lua` doesn't point to latest version, point to 5.5 would result in lots of "broken" lua packages so not a smart choice either. 
One has to accept that ecosystems differ, haskell follows stackage which isn't  latest version either.
And as stated in my previous post, I welcome a bump of lua to lua5.4 if someone steps up and do the work.
