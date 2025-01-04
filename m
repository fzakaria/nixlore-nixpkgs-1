From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace direct PR references to commits in patches
Date: Sat, 04 Jan 2025 07:01:29 +0000
Message-ID: <370724.c2570408407@nixpkgs.nixlore.dev>
In-Reply-To: <370724@nixpkgs.nixlore.dev>
References: <370724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370724#issuecomment-2570408407
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not really sufficient because GitHub will GC the old commits. The only truly safe way to vendor active PRs is to vendor the patches in tree.

In that case, the best solution would be to download patches from cache and vendor it. This PR prevents random hash failures if someone does a mass rebuild of `fetchpatch*`
