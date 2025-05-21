From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_z3:_4.14.1_=E2=86=92_4.15.0,_z3=5F4=5F14:_drop?=
Date: Wed, 21 May 2025 20:23:09 +0000
Message-ID: <407728.c2899142459@nixpkgs.nixlore.dev>
In-Reply-To: <407728@nixpkgs.nixlore.dev>
References: <407728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407728#issuecomment-2899142459
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I think about it, the `z3_4_15: drop` message might be misleading: the `z3_4_15/package.nix` file wasn't deleted, but rather the `z3/package.nix` got overwritten by it.

Edit: renamed to `z3_4_15: rename to z3`. This doesn't entirely capture the nuance of "the z3 already existed and now it just contains the old contents of z3_4_15" but I'd like to keep it concise here.
