From: "Nobody-alias-N" <Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] softether: fix build for GCC 14
Date: Wed, 22 Jan 2025 20:25:33 +0000
Message-ID: <375656.c2608195472@nixpkgs.nixlore.dev>
In-Reply-To: <375656@nixpkgs.nixlore.dev>
References: <375656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375656#issuecomment-2608195472
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your explanation.
I tried setting strictDeps to true, but that did not change the output for me.
I also tried to cross compile but I was not successful.

I say don't worry about it, it is probably just something on my end, don't waste your time on this.
I just want to make sure I don't misunderstand the part:
in the bash scripts I am supposed to see something like 
`#!/bin/sh` instead of 
`#!/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh` ?

or is `#!/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh`
the correct format I should get, and I just had it from the start?
