From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] haskellPackages: Stackage 23.17 -> 23.19
Date: Thu, 24 Apr 2025 08:44:43 +0000
Message-ID: <401105.c2826829670@nixpkgs.nixlore.dev>
In-Reply-To: <401105@nixpkgs.nixlore.dev>
References: <401105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401105#issuecomment-2826829670
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have done this a few times before. This sort of thing does happen. Unfortunately, the nixpkgs CI has not been designed with merge conflicts in mind which not only affects us, but is also a nuisance when dealing with staging(-next). The only CI that really matters, though, is Hydra.

We are free to cherry pick commits back and forth which is probably wise, so that interactions between changes are properly tested.
