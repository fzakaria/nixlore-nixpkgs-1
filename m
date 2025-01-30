From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.doctest: fix build and tests on ghc 9.12
Date: Thu, 30 Jan 2025 13:44:40 +0000
Message-ID: <377911.c2624558349@nixpkgs.nixlore.dev>
In-Reply-To: <377911@nixpkgs.nixlore.dev>
References: <377911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377911#issuecomment-2624558349
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`doctest.cabal` doesn't apply, but there are equivalent revisions on hackage, so you can remove that.
