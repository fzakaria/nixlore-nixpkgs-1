From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra-extensions.ghidra-golanganalyzerextension: init at 1.2.4
Date: Fri, 25 Oct 2024 22:22:00 +0000
Message-ID: <350850.c2438960512@nixpkgs.nixlore.dev>
In-Reply-To: <350850@nixpkgs.nixlore.dev>
References: <350850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350850#issuecomment-2438960512
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350850-to-release-24.05 origin/release-24.05
cd .worktree/backport-350850-to-release-24.05
git switch --create backport-350850-to-release-24.05
git cherry-pick -x 1d53554f151e5eed345903c3551b1b022bd6d51f ff947ad0d267bcf1b53b2592e1bd2edae2714129
```
