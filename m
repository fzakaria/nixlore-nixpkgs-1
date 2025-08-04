From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 17:28:00 +0000
Message-ID: <383165.c3151752501@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3151752501
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR the basic approach in this PR, no matter whether via upstream patch or manual replacement *only* works with the `setupGhc` change discussed in https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2251939150. Thus, I'll wait for feedback on that thread, before I implement any of the other changes - if we can't agree on the `setupGhc` change / have an alternative solution for it, we can't do this at all.
