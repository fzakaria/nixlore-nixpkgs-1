From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] postgresql: provide PL/Perl, PL/Python and PL/Tcl as packages
Date: Sat, 15 Mar 2025 11:35:47 +0000
Message-ID: <385859.c2726463806@nixpkgs.nixlore.dev>
In-Reply-To: <385859@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859#issuecomment-2726463806
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We currently package PL/R and PL/v8, but there are others like PL/Rust, PL/Haskell, PL/Java etc. as well. I assume some of those might need similar interfaces to provide packages - so it would be more consistent overall to have all of them work the same way instead of having some of them work via `postgresql.buildEnv` and others via the extension itself.

I added the same interface to PL/R, which demonstrates the similarity / consistency of this approach.
