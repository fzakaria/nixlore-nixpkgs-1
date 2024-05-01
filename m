From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] treewide: pin zig package in top-level instead of the function
Date: Wed, 01 May 2024 20:28:37 +0000
Message-ID: <307268.r2034400407@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268#pullrequestreview-2034400407
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with this change. It makes the packages fit the [`by-name` guidelines specific mention of this case](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults). As I understand, these were part of the RFC introducing by-name, so I don't think this is the place for re-negotiating that.


I also ran nixpkgs-review on this PR for both x86_64-linux and aarch64-darwin, and no packages were built, proving that no inputs were changed.

Additionally, this blocks https://github.com/NixOS/nixpkgs/pull/308248, which is part of the 24.05 milestone.

Reviewed-by: iFreilicht <iFreilicht@users.noreply.github.com>
