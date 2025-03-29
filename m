From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Sat, 29 Mar 2025 17:40:15 +0000
Message-ID: <391950.c2763869813@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2763869813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still looking for that (at least) second reverse dependency, which needs a fix for their compiler - currently running nixpkgs-review on this PR.

Still running, but the second one was pg_checksums.

All known cases where this would break reverse dependencies are fix (including an additional fix that I broke at some point earlier, when doing the pg_config stuff).
