From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 21.25 -> 22.7; ghc: 9.4.8 -> 9.6.4
Date: Mon, 04 Mar 2024 02:06:34 +0000
Message-ID: <279413.c1975527716@nixpkgs.nixlore.dev>
In-Reply-To: <279413@nixpkgs.nixlore.dev>
References: <279413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279413#issuecomment-1975527716
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering, what else needs fixing for this to be merged?

There was the `pkgsStatic` build failure of ghc-9.6.4 (#208959), right? Does that mean we should be also testing packages with executables under ghc-9.4.8?
