From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: update stackage and hackage
Date: Sat, 23 Mar 2024 21:38:20 +0000
Message-ID: <296524.c2016609571@nixpkgs.nixlore.dev>
In-Reply-To: <296524@nixpkgs.nixlore.dev>
References: <296524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296524#issuecomment-2016609571
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier I think we can do something similar to b79cc961fe98b158ea051ae3c71616872ffe8212 instead of 908f4e078955b61031328022d01405e557ccbc04 for GHC 9.2/4. I looked at the diff between releases and there seems to be no reason for the bound to be increased.
