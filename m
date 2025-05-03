From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 10.2.0 -> 11.2.1
Date: Sat, 03 May 2025 12:49:08 +0000
Message-ID: <399662.c2848614522@nixpkgs.nixlore.dev>
In-Reply-To: <399662@nixpkgs.nixlore.dev>
References: <399662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399662#issuecomment-2848614522
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails the checkPhase when called with `withCoreText = true`, which happens as a dependency of `pango` on darwin. I couldn't figure out whether we need adjustments in nixpkgs or whether that's an upstream issue.

CC @NixOS/darwin-maintainers
