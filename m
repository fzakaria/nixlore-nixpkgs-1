From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.11.0 -> 4.12.0
Date: Mon, 16 Dec 2024 13:46:51 +0000
Message-ID: <354670.c2545675809@nixpkgs.nixlore.dev>
In-Reply-To: <354670@nixpkgs.nixlore.dev>
References: <354670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354670#issuecomment-2545675809
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Coda-Coda 
> @jthulhu do you have any thoughts on this comment by @whowatchlist? I haven't looked into it.
> 
> > By the looks of ldd you don't need cadical at runtime, so nativeBuildInputs may be sufficent. ...
> > [#354671 (comment)](https://github.com/NixOS/nixpkgs/pull/354671#issuecomment-2508858647)

I've looked into it, and it seems indeed that the Lean compilation process embeds cadical directly into the produced binary, so there is no need to keep it around after that.
