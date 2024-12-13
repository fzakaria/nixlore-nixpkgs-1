From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Fix on macOS
Date: Fri, 13 Dec 2024 17:42:17 +0000
Message-ID: <364757.c2541946770@nixpkgs.nixlore.dev>
In-Reply-To: <364757@nixpkgs.nixlore.dev>
References: <364757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364757#issuecomment-2541946770
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The justification is that it's too much work to backport fixes to 5+ different versions. 
We rather want to spent the time to make sure we can fix those issues instead and keep the gap between versions upgrades smaller.
Also what issue you are referring to regarding `cabal2nix`?
