From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Thu, 12 Jun 2025 10:39:03 +0000
Message-ID: <416089.c2966091587@nixpkgs.nixlore.dev>
In-Reply-To: <416089@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#issuecomment-2966091587
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to reiterate Ben Gamari explained to me that previously "gold > lld >> bfd" these days bfd became better and gold is unmaintained so ghc switched the logic to "lld > bfd >> gold".
I know nothing about linkers and whether those rankings are also true in nixpkgs context but it seems reasonable to me that we should follow this. At least not force gold and probably should provide lld in the future.
