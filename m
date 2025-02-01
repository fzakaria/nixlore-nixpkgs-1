From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.12-mpi4py: Segmentation fault during tests
Date: Sat, 01 Feb 2025 16:12:31 +0000
Message-ID: <376970.c2629011284@nixpkgs.nixlore.dev>
In-Reply-To: <376970@nixpkgs.nixlore.dev>
References: <376970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376970#issuecomment-2629011284
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Luckily, just as I was about to patch it, upstream made a new release which of course includes the patch mentioned, so here you go:

- https://github.com/NixOS/nixpkgs/pull/378568
