From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miriway: 0-unstable-2024-06-13 -> 0-unstable-2024-07-17
Date: Thu, 18 Jul 2024 10:16:26 +0000
Message-ID: <328107.r2185354022@nixpkgs.nixlore.dev>
In-Reply-To: <328107@nixpkgs.nixlore.dev>
References: <328107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328107#pullrequestreview-2185354022
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Only touches a file from their snap infra, LGTM.

aarch64 VM test failure is due to mesa bug, waiting for mesa 24.1.3 to land in master to fix this: https://github.com/NixOS/nixpkgs/commit/5a56b5dfb19b1b2db9360a3bc1dd98c7cc42b331

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
