From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] haskellPackages: update stackage and hackage
Date: Tue, 31 Dec 2024 23:24:04 +0000
Message-ID: <369373.c2566750996@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373#issuecomment-2566750996
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this PR notably regresses `echidna` (due to the hevm update). There will be ample time to merge a fix into staging, staging-next and even master eventually since it doesn't have many (any?) reverse dependencies. cc @hellwolf @arcz
