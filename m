From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] haskellPackages: update stackage and hackage
Date: Fri, 08 Nov 2024 07:50:51 +0000
Message-ID: <354270.c2463980922@nixpkgs.nixlore.dev>
In-Reply-To: <354270@nixpkgs.nixlore.dev>
References: <354270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354270#issuecomment-2463980922
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[OfBorg's estimate](https://gist.github.com/GrahamcOfBorg/ba3f884e397079971a8ee0361e6372a0) from that iteration was around 51k rebuilds total (all 4 platforms).  The haskell-updates jobset prepared about 14k, which is partially because we deactivated its darwin builds some time ago.
