From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-scripts: just don't depend on Nix
Date: Tue, 01 Apr 2025 16:06:23 +0000
Message-ID: <395147.c2769874946@nixpkgs.nixlore.dev>
In-Reply-To: <395147@nixpkgs.nixlore.dev>
References: <395147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395147#issuecomment-2769874946
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But: this will reduce the "pureness" of the package.
However: it's not that bad, since we're expected to have nix anyway.

Sorta. It'll also increase the amount of it actually doing what the user asked for by not using a random nix it likes rather than the nix the user put in nix.package.
