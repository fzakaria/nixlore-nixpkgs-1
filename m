From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.splitmix: fix build on js backend
Date: Sat, 29 Mar 2025 16:09:31 +0000
Message-ID: <393855.c2763611382@nixpkgs.nixlore.dev>
In-Reply-To: <393855@nixpkgs.nixlore.dev>
References: <393855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393855#issuecomment-2763611382
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I test ghcjs?

I tried `haskell.packages.ghcjs.splitmix` - but this gives me ghcjs 8.10 (?), and that fails to build.
