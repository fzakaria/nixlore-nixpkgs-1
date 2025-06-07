From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Sat, 07 Jun 2025 14:10:10 +0000
Message-ID: <406825.c2952527645@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2952527645
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At one point I was tracking with the back-and-forth on this PR, but I've lost the plot. Where are we with this effort?

I think all the pre-requisites have been merged to do https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2889030491 for `evalPurity` now.

This will still leave us with the `badFiles` and `conflictingPaths` checks. Those seem to be static analysis and thus not really related to eval. I think they might actually fit well into nixpkgs-vet. I was thinking about adding them to `ci/nixpkgs-vet.nix` first, with the goal of somebody upstreaming them?
