From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ultraleap-hand-tracking
Date: Sun, 03 Mar 2024 18:05:46 +0000
Message-ID: <292624.c1975247467@nixpkgs.nixlore.dev>
In-Reply-To: <292624@nixpkgs.nixlore.dev>
References: <292624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292624#issuecomment-1975247467
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Finally, I have reached out to ultraleap to see if they would be willing to release the source code for package repository maintainers.

Hmm, thats kind but I think that does sadly not make that much sense, because the source code would need to be publicly available. Nix is all about reproducibility, meaning that everyone would need to be able to access the source code for this package to be reproducible. I hope you understand whats the issue with that. We can try to package it regardless, tho!

PS: When I say "we", I mean any voluntary contributor to nixpkgs or the whole linux ecosystem. As everyone here is just contributing to this, because they want to :)
