From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: add `zerocallusedregs` hardening flag, add `pkgsExtraHardening` package set
Date: Mon, 18 Dec 2023 17:39:10 +0000
Message-ID: <274089.c1861156548@nixpkgs.nixlore.dev>
In-Reply-To: <274089@nixpkgs.nixlore.dev>
References: <274089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274089#issuecomment-1861156548
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hardeningUnsupportedFlagsByTargetPlatform` isn't an attr on stdenv, it's an attr on the compiler derivation - I don't think we've documented the interface between the compiler and `cc-wrapper` (e.g. `hardeningUnsupportedFlags`) before.

`pkgsExtraHardening` should probably get some documentation, and these changes should get added to the release notes - but I'd like to know if people are going to throw these ideas out (or ask for significant changes) before I go and write these.

Speaking of which #273840 could still do with a review.
