From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: use `targetPlatform` to detect `pkgsLLVM`, unbreak with LLVM and musl
Date: Fri, 07 Feb 2025 20:56:25 +0000
Message-ID: <379632.c2644112581@nixpkgs.nixlore.dev>
In-Reply-To: <379632@nixpkgs.nixlore.dev>
References: <379632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379632#issuecomment-2644112581
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The composition introduced in that PR was honestly a game changer in solving this problem
> 
> Is it not just sugar for setting `{ useLLVM = true; config = "x86_64-unknown-linux-musl"; }` or whatever?

Essentially yes. I guess the most value those predefined package sets bring is.. the fact that they encode this knowledge and thus you're more likely to find something that doesn't immediately break everything. Similar to `lib/systems/examples.nix`, but for non-cross. So yeah, convenience.
