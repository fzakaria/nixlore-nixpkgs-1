From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 26 Mar 2025 16:30:17 +0000
Message-ID: <369283.r2717862127@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#pullrequestreview-2717862127
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the number of packages added, should this target `staging`? cc @mweinelt and @vcunat.

I see eight builds failing from `typstPackages`:

* `typstPackages.glossarium_0_2_3`
* `typstPackages.glossarium_0_2_4`
* `typstPackages.numty_0_0_5`
* `typstPackages.glossarium_0_2_0`
* `typstPackages.glossarium_0_2_5`
* `typstPackages.glossarium_0_1_0`
* `typstPackages.ncku-later_0_1_0`
* `typstPackages.songb_0_1_0`

I was surprised to see so many previous releases in this package set.
