From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(ghc): address cc-wrapper warning on darwin
Date: Sun, 23 Mar 2025 14:52:43 +0000
Message-ID: <391975.c2746256355@nixpkgs.nixlore.dev>
In-Reply-To: <391975@nixpkgs.nixlore.dev>
References: <391975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391975#issuecomment-2746256355
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've fixed this by having hadrian unconditionally set the target (addressing a TODO item in `common-hadrian.nix`) 

I'm doing something related in https://github.com/NixOS/nixpkgs/pull/383165/commits/02662cb15ed56043890a39dbbd910221530742d6, which also leads to passing target unconditionally.

Have not tested your approach here, yet - just wanted to mention it for now.
