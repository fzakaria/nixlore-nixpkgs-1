From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Wed, 05 Mar 2025 16:49:25 +0000
Message-ID: <387308.rc1981801854@nixpkgs.nixlore.dev>
In-Reply-To: <387308.r2661764062@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.r2661764062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r1981801854
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix

I'm not sure if we need a whole team for this. Usually teams maintain entire ecosystems of packages. If `roc` is just a single package, and not a loosely-related ecosystem, then just adding each maintainer to the package's `meta.maintainers` list is fine.
