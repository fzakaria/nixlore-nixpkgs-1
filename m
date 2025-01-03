From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11
Date: Fri, 03 Jan 2025 14:29:08 +0000
Message-ID: <370445.c2569301480@nixpkgs.nixlore.dev>
In-Reply-To: <370445@nixpkgs.nixlore.dev>
References: <370445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370445#issuecomment-2569301480
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I‘m a bit confused by the splitting strategy – we should send a PR with <500 rebuilds to `master` and stuff like the Go unpin to `staging`. Keeping things in as few PRs as possible is good because merging two 250‐rebuild PRs in quick succession is as bad as merging a 500‐rebuild PR, since the bottleneck is Hydra job scheduling on the next channel bump.
