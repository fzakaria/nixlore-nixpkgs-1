From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chia-rs: fix dependency patch and add missing check inputs
Date: Sun, 26 Nov 2023 20:42:18 +0000
Message-ID: <270155.c1826891307@nixpkgs.nixlore.dev>
In-Reply-To: <270155@nixpkgs.nixlore.dev>
References: <270155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270155#issuecomment-1826891307
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR seems generally fine. Had to dig up through some history to figure out why this Cargo.lock vendoring is required - looks like upstream disabled building the `wheel` subdir by default, which means their lockfile doesn't include the deps for it.
> 
> Given that this package seems to be unmaintained, I question whether it should be kept in the package set. It keeps being broken, the maintainer team seems mostly inactive and other members of the community are having to step up to keep it up to date and building.
> 
> @lourkeur can you commit to keeping this up to date and unbroken in the future, or should we remove this derivation from nixpkgs?

I cannot commit, please see #270254
