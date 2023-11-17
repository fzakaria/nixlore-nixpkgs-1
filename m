From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Fri, 17 Nov 2023 04:47:07 +0000
Message-ID: <267640.c1815742611@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1815742611
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest splitting out the `bcachefs-tools` version-bump into a separate PR.

FWIW personally I'm now using:

- https://github.com/NixOS/nixpkgs/pull/266027

and running bcachefs from `linux-next-20231107`.  It is really, really solid.  So I don't object to this PR but I also won't be likely to test it until `linux_testing` gets past `next-20231107`.
