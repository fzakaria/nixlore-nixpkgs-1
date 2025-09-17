From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Depend on gitMinimal instead of git
Date: Wed, 17 Sep 2025 12:35:46 +0000
Message-ID: <425114.r3234225802@nixpkgs.nixlore.dev>
In-Reply-To: <425114@nixpkgs.nixlore.dev>
References: <425114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425114#pullrequestreview-3234225802
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I just checked, both `git` and `gitMinimal` use `ssh` from `PATH`, and `nix-prefetch-git` does not set `PATH` at the moment, so it's independent of which one is used.

The differences between `git` and `gitMinimal` don't appear relevant for `nix-prefetch-git`: https://github.com/NixOS/nixpkgs/blob/46dfa0a017609c8e3a3432bfe8fe40a1e5d72e06/pkgs/top-level/all-packages.nix#L1220-L1226

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
