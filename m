From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: 0.14.17 -> 0.15.5
Date: Mon, 04 Nov 2024 11:35:20 +0000
Message-ID: <353607.c2454480485@nixpkgs.nixlore.dev>
In-Reply-To: <353607@nixpkgs.nixlore.dev>
References: <353607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353607#issuecomment-2454480485
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also someday it might make sense to include those in a special derivation output and wrap `make install-html` or similar

I agree, we can put those docs in a `"devdoc"` output when that is ready.

> It looks like running `install documentation/sile.pdf ...` manually is the only realistic way right now. It's basically the only documentation artifact I'd include for now.

Done.
