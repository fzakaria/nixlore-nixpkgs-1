From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.haskell.ghcWithPackages: init
Date: Wed, 11 Jun 2025 13:51:05 +0000
Message-ID: <415638.c2962857612@nixpkgs.nixlore.dev>
In-Reply-To: <415638@nixpkgs.nixlore.dev>
References: <415638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415638#issuecomment-2962857612
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the `shellFor` test is already broken, I think merging this will not introduce any more breakage than there is already (not sure whether those tests are run by hydra, for example?).
