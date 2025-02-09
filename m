From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Sun, 09 Feb 2025 20:01:15 +0000
Message-ID: <357744.c2646561645@nixpkgs.nixlore.dev>
In-Reply-To: <357744@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#issuecomment-2646561645
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 9.12 only is fine?

I think by default it tests the default version and `ghcHEAD` which may be close enough?! Maybe should be reworked a bit there though.
