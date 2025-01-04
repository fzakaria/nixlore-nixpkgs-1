From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace direct PR references to commits in patches
Date: Sat, 04 Jan 2025 01:59:35 +0000
Message-ID: <370724.c2570001381@nixpkgs.nixlore.dev>
In-Reply-To: <370724@nixpkgs.nixlore.dev>
References: <370724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370724#issuecomment-2570001381
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not really sufficient because GitHub will GC the old commits. The only truly safe way to vendor active PRs is to vendor the patches in tree.

(`fetchpatch2` without `?full_index=1` is also a reproducibility issue because it does not filter out the `index …` lines that vary with repository size.)
