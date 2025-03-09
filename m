From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Sun, 09 Mar 2025 11:57:50 +0000
Message-ID: <371032.c2708820006@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2708820006
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc 9.8 is a perfectly fine compiler. The fact that it doesn’t get new features is no problem for nixpkgs and I am not aware of any security issues.
Besides that we are constrained by following a stackage release. Not doing that would be an insurmountable amount of work especially considering limited maintainer resources.
That being said, if we had enough resources we could try to follow nightly instead of LTS. (which would also have advantages, it’s sometimes hard to say which is more work.) But certainly we have to land this PR first, jumping a ghc version seems quite unwise.
