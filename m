From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: elaborate properly with non-matching system / config / parsed args
Date: Sun, 03 Nov 2024 16:48:33 +0000
Message-ID: <351608.c2453493148@nixpkgs.nixlore.dev>
In-Reply-To: <351608@nixpkgs.nixlore.dev>
References: <351608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351608#issuecomment-2453493148
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @[nix-owners](https://github.com/apps/nix-owners) nix-owners bot requested a review from [infinisil](https://github.com/infinisil)

@infinisil Looking at the ci/OWNERS file, I don't understand why the bot pinged you. Or why it did now, but not before. On the latest force push, I only added tests to `/lib/tests/systems.nix`. I guess this triggers because you are set up as code owner for `/lib` overall. But you were not pinged before, when I already made changes to `/lib/systems`. Is this expected, i.e. will a later rule for a sub directory "take away" your code owner for the top-level? And if so, it's an odd combination that you will be pinged for tests for systems, but not the code itself ;)
