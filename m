From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-llvm-cov: 0.6.2 -> 0.6.5
Date: Sat, 27 Jan 2024 07:47:44 +0000
Message-ID: <283533.c1913058406@nixpkgs.nixlore.dev>
In-Reply-To: <283533@nixpkgs.nixlore.dev>
References: <283533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283533#issuecomment-1913058406
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails in the same way for me on a different machine as well. Maybe it works for you because you have an old version of the FOD with a matching hash in your Nix store already? Maybe try setting all the hashes to the empty string and seeing if Nix gives you the same or different hashes as you try building again? It's also interesting that CI is green...
