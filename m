From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changelog-d: fix build
Date: Wed, 15 May 2024 08:19:20 +0000
Message-ID: <302917.c2111870428@nixpkgs.nixlore.dev>
In-Reply-To: <302917@nixpkgs.nixlore.dev>
References: <302917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302917#issuecomment-2111870428
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest moving this override to `pkgs/development/haskell/configuration-common.nix`. Otherwise the Haskell package fails to build and our infrastructure apparently can't deal with broken non-hackage packages: https://github.com/NixOS/nixpkgs/pull/307204#discussion_r1601145335
