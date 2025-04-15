From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vintagestory: 1.20.6 -> 1.20.7
Date: Tue, 15 Apr 2025 20:50:37 +0000
Message-ID: <398627.c2807470427@nixpkgs.nixlore.dev>
In-Reply-To: <398627@nixpkgs.nixlore.dev>
References: <398627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398627#issuecomment-2807470427
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix-shell -p nixpkgs-review --run "nixpkgs-review pr 398627"`
> 
> --------- Report for 'x86_64-linux' --------- 1 package built: vintagestory
> 
> Builds and runs.
> 
> Wanting to double check as we're on track to 25.05 release if we're still good to accept PRs to `master` until 23-April ? If so, I'll approve the PR.

Only certain important packages are frozen before release, vintagestory is not one of them.
