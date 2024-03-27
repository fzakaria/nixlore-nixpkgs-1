From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Wed, 27 Mar 2024 13:55:07 +0000
Message-ID: <299429.c2022834758@nixpkgs.nixlore.dev>
In-Reply-To: <299429@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#issuecomment-2022834758
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac :

> _should some of these patches be pushed upstream?_

All of the patches in this PR are pending upstream, see: https://github.com/nix-community/vulnix/pull/80.
As far as I know, no one is maintaining vulnix currently and that PR has been pending for a long time. Which is why I think if we want to update sbomnix in nixpkgs, we have to include the patches here.

> _Also some of these python packages could go in the python section of nixpkgs to be used by other packages._

I agree some of them could later go to nixpkgs (e.g. nix-visualize), but some are also downgrades or other workarounds.
