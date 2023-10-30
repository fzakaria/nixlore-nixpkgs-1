From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep-all: 0.9.6 -> 1.0.0-alpha.5
Date: Mon, 30 Oct 2023 17:30:50 +0000
Message-ID: <264362.c1785720815@nixpkgs.nixlore.dev>
In-Reply-To: <264362@nixpkgs.nixlore.dev>
References: <264362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264362#issuecomment-1785720815
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 264362` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ripgrep-all

Tested the resulted binary against the files in `nixpkgs-review/exampledir/demo`, and it seems to work. Confirmed that the tests that were removed from `installCheckPhase` are part of the `cargo test` tests that run during the build now.
