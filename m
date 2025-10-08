From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: 25.01 -> 25.08, mlt: 7.30 -> 7.32, fix mlt-qt6 in shotcut
Date: Wed, 08 Oct 2025 17:17:09 +0000
Message-ID: <421788.c3382513125@nixpkgs.nixlore.dev>
In-Reply-To: <421788@nixpkgs.nixlore.dev>
References: <421788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421788#issuecomment-3382513125
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-421788-to-release-25.05 origin/release-25.05
cd .worktree/backport-421788-to-release-25.05
git switch --create backport-421788-to-release-25.05
git cherry-pick -x dcd01e0d946cbf6db8166865a28e8e829191314b 89d8985dffc068ad5b2195473086257b48d239ff 47780b3415d3b004c6f7ba70e99521bd8430e930 be1ff94ea67dcdeda692068537ed0ebed04183af
```
