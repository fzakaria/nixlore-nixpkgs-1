From: "markusscherer" <markusscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souffle: 2.4.1 -> 2.5
Date: Tue, 25 Mar 2025 11:31:46 +0000
Message-ID: <392748.c2750958837@nixpkgs.nixlore.dev>
In-Reply-To: <392748@nixpkgs.nixlore.dev>
References: <392748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392748#issuecomment-2750958837
X-GitHub-Login: markusscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, I just asked a colleague with a MacBook (`aarch64-darwin`) to try to build the updated derivation and it failed with the the same error as is shown here: https://logs.ofborg.org/?key=nixos/nixpkgs.392748&attempt_id=750a2244-c4a2-4c25-910e-2563b63b6065

Unfortunately, I don't have a MacOS computer at my disposal, so I cannot debug it.

It seems, however, that the build failure is not nix-specific.

Upstream issue: https://github.com/souffle-lang/souffle/issues/2530
Apparent fix, that's not yet merged in upstream: https://github.com/souffle-lang/souffle/pull/2536
