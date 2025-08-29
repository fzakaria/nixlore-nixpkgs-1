From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.astropy-helpers: fix build for py312+; python3Packages.astroquery: fix build
Date: Fri, 29 Aug 2025 08:05:58 +0000
Message-ID: <424335.c3236131526@nixpkgs.nixlore.dev>
In-Reply-To: <424335@nixpkgs.nixlore.dev>
References: <424335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424335#issuecomment-3236131526
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amadejkastelic I did not realize that astroquery was still using it, thanks for the heads up. I suggest we keep astropy-helper for now; we'll drop it once astroquery is updated to a new build system.
