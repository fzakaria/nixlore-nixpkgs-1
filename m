From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tailscale:_1.58.0_=E2=86=92_1.58.2?=
Date: Wed, 24 Jan 2024 02:01:27 +0000
Message-ID: <283357.r1840262010@nixpkgs.nixlore.dev>
In-Reply-To: <283357@nixpkgs.nixlore.dev>
References: <283357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283357#pullrequestreview-1840262010
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah it's a shame I was distracted or I would have NAKed the 1.58 update for nixpkgs :(

The crash fix is thankfully for a relative minority of network setups, and on linux the daemon restarts immediately so can somewhat heal, but yeah would be good to merge promptly.

Reviewed-by: danderson <danderson@users.noreply.github.com>
