From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: july 2025 updates for dotnet 8/9
Date: Fri, 11 Jul 2025 21:34:31 +0000
Message-ID: <424312.c3063918157@nixpkgs.nixlore.dev>
In-Reply-To: <424312@nixpkgs.nixlore.dev>
References: <424312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424312#issuecomment-3063918157
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-424312-to-release-25.05 origin/release-25.05
cd .worktree/backport-424312-to-release-25.05
git switch --create backport-424312-to-release-25.05
git cherry-pick -x c20e069e58099b912bfa342fbb568350e74793aa afedda5dda221bbc5b828e6f52f3693fdc26ed00 f1decc9abe9fa3ae29d84e8b8ee84613220025ff 93a23fe32c0d6fe8960da2cb65a1315ac20cc175 95afbf497426b1be679844c1ef8dbb6f76f799a6
```
