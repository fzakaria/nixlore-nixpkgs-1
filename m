From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gcc6,gcc6Stdenv,gfortran6,gcj}: drop
Date: Sun, 15 Sep 2024 14:13:12 +0000
Message-ID: <341714.c2351611420@nixpkgs.nixlore.dev>
In-Reply-To: <341714@nixpkgs.nixlore.dev>
References: <341714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341714#issuecomment-2351611420
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 341714` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

I also verified the cross‐compilation test from the PR message on `x86_64-darwin` through Rosetta 2, as those compiler versions don’t support `aarch64-darwin` anyway (at least for cross).
