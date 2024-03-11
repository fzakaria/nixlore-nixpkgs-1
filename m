From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-rc.16 backports
Date: Mon, 11 Mar 2024 07:41:50 +0000
Message-ID: <294824.c1987795349@nixpkgs.nixlore.dev>
In-Reply-To: <294824@nixpkgs.nixlore.dev>
References: <294824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294824#issuecomment-1987795349
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are already on a release candidate from last month. Can't we wait for a new tag instead?

I'm not maintainer of this package so the decision is not up to me. However the current version in nixpkgs is not working on some browsers (https://github.com/kanidm/kanidm/issues/2593). This is redhibitory for my personal use. I didn't want to keep my patch only for me but I would understand if we wait. Finally it seems that upstream docker images do ship a kanidm version along the 1.1.0-rc.16 branch instead of staying on the 1.1.0-rc.16 tag (according to https://github.com/kanidm/kanidm/issues/2600#issuecomment-1972476770).

But may be a better way to make this PR is by using a patch to cherry pick the zstd decompression fix commit linked above.
