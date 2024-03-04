From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ultraleap-hand-tracking
Date: Mon, 04 Mar 2024 01:53:53 +0000
Message-ID: <292624.c1975517983@nixpkgs.nixlore.dev>
In-Reply-To: <292624@nixpkgs.nixlore.dev>
References: <292624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292624#issuecomment-1975517983
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, thats kind but I think that does sadly not make that much sense, because the source code would need to be publicly available. Nix is all about reproducibility, meaning that everyone would need to be able to access the source code for this package to be reproducible. I hope you understand whats the issue with that. We can try to package it regardless, tho!

When I said *for* package repository maintainer, I meant it more as a "release the source code to everyone so that package repository maintainers can build it", rather than "release it exclusively to package repository maintainers."

Worst case, we treat the pre-built stuff as blobs. It's unlikely anyone will try to get this merged anyway.
