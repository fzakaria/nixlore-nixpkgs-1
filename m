From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: update stackage and hackage
Date: Sat, 30 Mar 2024 10:09:54 +0000
Message-ID: <296524.c2028001355@nixpkgs.nixlore.dev>
In-Reply-To: <296524@nixpkgs.nixlore.dev>
References: <296524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296524#issuecomment-2028001355
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arcz was not pinged about the [failure](https://hydra.nixos.org/build/254311642) of `hevm` this time; not sure how that didn't happen. However it looks like they were pinged about it on the previous PR, so have had plenty of notice.

I plan on merging this branch tomorrow.

EDIT: the package was already transitively broken, which is why maintainer ping didn't happen. It became transitively unbroken when HSH was fixed, but now it is directly broken, hence it appears in the report. Everything is working as intended.
