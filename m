From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc96{3,4}: fix builds on aarch64-linux
Date: Mon, 17 Mar 2025 15:39:09 +0000
Message-ID: <390688.c2729991527@nixpkgs.nixlore.dev>
In-Reply-To: <390688@nixpkgs.nixlore.dev>
References: <390688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390688#issuecomment-2729991527
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need this fix? Couldn’t we just drop those ghc versions?

Yeah, I suppose they'll be dropped in the next stable. haskell.nix currently uses one of these versions for bootstrapping and, while that will also eventually be updated, I figured it would be nice to have these versions build while they're available.
