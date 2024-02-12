From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.5.0 -> 2.6.0
Date: Mon, 12 Feb 2024 00:09:06 +0000
Message-ID: <287040.c1937924117@nixpkgs.nixlore.dev>
In-Reply-To: <287040@nixpkgs.nixlore.dev>
References: <287040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287040#issuecomment-1937924117
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to staging-next for testing, no new failures building `passthru.tests` on macos 12 x86_64 & nixos x86_64 (excluding haskell test, ghc too big). Also got no new failures from `pkgsStatic.expat.tests` on nixos x86_64.
