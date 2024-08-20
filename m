From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shapely_1_8: disable failing test
Date: Tue, 20 Aug 2024 08:43:53 +0000
Message-ID: <331285.r2247355529@nixpkgs.nixlore.dev>
In-Reply-To: <331285@nixpkgs.nixlore.dev>
References: <331285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331285#pullrequestreview-2247355529
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik, sorry for the delayed review.

It looks like kikit has started allowing for newer versions of shapely (https://github.com/yaqwsx/KiKit/issues/574#issuecomment-1879721181)!

How about we instead change kikit to use shapely 2 and drop shapely 1.8 from nixpkgs? Basically, what you tried to do over in https://github.com/NixOS/nixpkgs/pull/268277 before @matusf and I stopped you (sorry!).
