From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynitrokey: 0.4.47 -> 0.4.49
Date: Fri, 19 Jul 2024 02:27:46 +0000
Message-ID: <328197.c2237945657@nixpkgs.nixlore.dev>
In-Reply-To: <328197@nixpkgs.nixlore.dev>
References: <328197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328197#issuecomment-2237945657
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand that error or what would cause it or how to approach troubleshooting/fixing.

If my understanding is correct, then nixpkgs-review should simply merge this branch onto master in a local git worktree, build all changed packages, and provide a shell with build results and built packages. I'm not sure why this error occurs in nixpkgs-review shell when it does not occur when doing that same thing manually, i.e. I have rebased this branch of latest master, and running `nix run github:frogamic/nixpkgs/pynitrokey-update#pynitrokey` (and `#nitrokey-app2`) works correctly with no cryptography errors.
