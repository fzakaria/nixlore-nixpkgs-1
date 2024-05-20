From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-option` needs rewriting
Date: Mon, 20 May 2024 16:32:13 +0000
Message-ID: <293543.c2120798284@nixpkgs.nixlore.dev>
In-Reply-To: <293543@nixpkgs.nixlore.dev>
References: <293543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293543#issuecomment-2120798284
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems very reasonable! But will it have an obvious drawback in speed?

I'd doubt there is any real impact. The "correct" way is to bind to the Lix C bindings when they're done with Python and have a Python program. But if we understand well what our semantics should be it will help a lot with writing one in the future; the c++ one needs to go regardless.
