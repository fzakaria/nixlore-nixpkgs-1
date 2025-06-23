From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: 0.8.7 -> 0.8.8
Date: Mon, 23 Jun 2025 16:14:06 +0000
Message-ID: <419302.c2997088090@nixpkgs.nixlore.dev>
In-Reply-To: <419302@nixpkgs.nixlore.dev>
References: <419302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419302#issuecomment-2997088090
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also a little bit of irony that I plan to remove elm-instrument anyway. 

Oh, elm-instrument and elm-coverage were both dropped here: https://github.com/NixOS/nixpkgs/pull/415911
So the only 9.4 package in haskell-updates is elm-format.

> we can target haskell-updates and thus be at mercy of merge of that branch

This is the easiest option given that there are a bunch of elm-related changes already staged there.
