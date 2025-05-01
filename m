From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] Reanimate pandoc on i686
Date: Thu, 01 May 2025 11:12:41 +0000
Message-ID: <403111.c2844660008@nixpkgs.nixlore.dev>
In-Reply-To: <403111@nixpkgs.nixlore.dev>
References: <403111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403111#issuecomment-2844660008
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem with fetching Github PRs is that if the PR is ever deleted, Github will GC the actual commits, and then poof.

Exactly. It's not just when the PR is deleted, it's quite likely even when it's merged, because the commit hashes don't stay the same on a rebase-merge or squash-merge. This will just break current nixpkgs at some point in the future.
