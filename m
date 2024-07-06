From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sat, 06 Jul 2024 17:16:53 +0000
Message-ID: <325074.c2211823553@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211823553
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * For packages with multiple sources, it can update `src` while the other ones will remain stale.

This would be a case where a custom update script is needed anyway.

> * This might cause r-ryantm to open a broken PR (not all packages are covered by tests).

Broken how? It would at least build, as the bot tries to build it before sending a PR.

> * It might update to versions that are not considered stable (e.g. odd-unstable version scheme).

Same as above, we'd want a custom script if some versions need to be handled differently.
