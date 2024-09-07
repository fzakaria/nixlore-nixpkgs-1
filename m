From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc910 05/09 fixes of some packages
Date: Sat, 07 Sep 2024 20:54:17 +0000
Message-ID: <340116.c2336438241@nixpkgs.nixlore.dev>
In-Reply-To: <340116@nixpkgs.nixlore.dev>
References: <340116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340116#issuecomment-2336438241
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, makes sense.
So 1. we do actually build hoogle for all ghcs, so this is great. Can you maybe just enable the hoogle job like you enabled the hls job before?
2. sure let’s merge the rest as well, will probably not hurt anyone.
