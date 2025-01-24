From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10.fetchDeps: fix reproducibility
Date: Fri, 24 Jan 2025 19:44:18 +0000
Message-ID: <376474.c2613261175@nixpkgs.nixlore.dev>
In-Reply-To: <376474@nixpkgs.nixlore.dev>
References: <376474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376474#issuecomment-2613261175
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this by running `nix build github:gepbird/nixpkgs/test-pnpm-10-fix-reproducability#fedistar.fedistar-frontend.pnpmDeps` 2 times and getting the same `sha256-LurQqfd2r3ggqfBttZTOz2bhQ/r7pqEINkY16ZaIr8I=` hash.
