From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add stdenv-wide override of all derivations
Date: Fri, 29 Mar 2024 08:36:04 +0000
Message-ID: <299416.c2026878343@nixpkgs.nixlore.dev>
In-Reply-To: <299416@nixpkgs.nixlore.dev>
References: <299416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299416#issuecomment-2026878343
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Delaying making changes to the FreeBSD bootstrap and leaving as a draft for now.  Will rebase and complete it once #296581 gets merged, since it brings all of the non-builtin derivations within the stages, which makes my goal of ensuring all derivations are built within the context of a bootstrap stage (rather than in the outer `let` expression of a `.nix` file) so that they can be modified by a `derivationArgTransform` propagated through the stages much easier.
