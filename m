From: "itpropro" <itpropro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Wed, 07 May 2025 21:10:16 +0000
Message-ID: <282798.c2860372630@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2860372630
X-GitHub-Login: itpropro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW: until these PRs land, you can just vendor the functions locally without needing to rebuild the world.
> 
> I’m going to read up on what happened here and split this PR into just the `importCargoLock` fixes, as @TomaSajt already split off the `fetchCargoVendor` ones. (@junjihashimoto Would you mind if I reused this PR/branch, or should I just open a new one?)

Can you give a little hint what the best way would be to achieve this? I would have tried to apply an overlay patch...
