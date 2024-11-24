From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlandPlugins.hyprscroller: 0-unstable-2024-11-09 -> 0-unstable-2024-11-23
Date: Sun, 24 Nov 2024 09:34:29 +0000
Message-ID: <358404.c2495890759@nixpkgs.nixlore.dev>
In-Reply-To: <358404@nixpkgs.nixlore.dev>
References: <358404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358404#issuecomment-2495890759
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358404-to-release-24.11 origin/release-24.11
cd .worktree/backport-358404-to-release-24.11
git switch --create backport-358404-to-release-24.11
git cherry-pick -x 5af83619bbf5998bcbc28e80342b754c2574a538 4e305c3a5454b91fb2ef955d466d3f912ec980f7
```
