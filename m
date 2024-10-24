From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Another call for Darwin maintainers
Date: Thu, 24 Oct 2024 10:05:35 +0000
Message-ID: <323144.c2434846674@nixpkgs.nixlore.dev>
In-Reply-To: <323144@nixpkgs.nixlore.dev>
References: <323144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323144#issuecomment-2434846674
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be happy to help review and fix darwin packages as well.
I recently [fixed zed-editor on darwin](https://github.com/NixOS/nixpkgs/pull/329653), which went through a few iterations until it settled on the new Apple SDK pattern (currently in staging-next).
I'm maintaining five packages, four of which are now running on darwin and the other being a Flutter package (so bringing that to darwin is currently blocked by the Nix Flutter toolchain being Linux-only).
I also try to [provide (upstream) patches](https://github.com/arxanas/git-branchless/pull/1400) improving the build experience on darwin for Nix packages I'm not maintaining.
