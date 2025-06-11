From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.haskell.ghcWithPackages: init
Date: Wed, 11 Jun 2025 11:33:51 +0000
Message-ID: <415638.c2962336450@nixpkgs.nixlore.dev>
In-Reply-To: <415638@nixpkgs.nixlore.dev>
References: <415638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415638#issuecomment-2962336450
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the shellFor test never failed because it doesn't try to do anything requiring dynamic libraries? It does use ghcWithPackages internally as well.
