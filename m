From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Thu, 26 Sep 2024 06:14:27 +0000
Message-ID: <332733.c2376025046@nixpkgs.nixlore.dev>
In-Reply-To: <332733@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#issuecomment-2376025046
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-332733-to-release-24.05 origin/release-24.05
cd .worktree/backport-332733-to-release-24.05
git switch --create backport-332733-to-release-24.05
git cherry-pick -x 083bcedfa91b6a2d3e0065d94ae4c00f14a36169 964d6c6fe0efa1c6fde66cf49dc78d1598d05314 8f0bfe093a30dbfd181759f85f4299eb1bfed21b 6498cc6cf5d270fc5cc80fb23848f6b572c83caf c671a808fedf18c4fac6f4057547ffc1ce765517
```
