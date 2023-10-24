From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc: 9.4.6 -> 9.4.7 (backport) [23.05]
Date: Tue, 24 Oct 2023 02:55:07 +0000
Message-ID: <263050.c1776419491@nixpkgs.nixlore.dev>
In-Reply-To: <263050@nixpkgs.nixlore.dev>
References: <263050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263050#issuecomment-1776419491
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's make sure some things still build:

@ofborg build haskell.packages.ghc947.conduit
