From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: enable NUMA in rts if supported
Date: Tue, 15 Jul 2025 09:09:46 +0000
Message-ID: <425052.c3072818312@nixpkgs.nixlore.dev>
In-Reply-To: <425052@nixpkgs.nixlore.dev>
References: <425052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425052#issuecomment-3072818312
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do wonder where the two darwin rebuilds come from. Do we build a cross compiler to linux from darwin? I can't immediately tell from release-haskell.nix.

Edit: It's `darwin.linux-builder-x86_64`, `darwin.linux-builder` and `release-checks`, whatever those are.
