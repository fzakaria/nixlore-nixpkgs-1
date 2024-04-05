From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discord: 0.0.46 -> 0.0.47; discord: 0.0.296 -> 0.0.298; discord-canary: 0.0.323 -> 0.0.326; discord-canary: 0.0.435 -> 0.0.451; discord-ptb: 0.0.102 -> 0.0.105; discord-development: 0.0.31 -> 0.0.39;
Date: Fri, 05 Apr 2024 09:02:12 +0000
Message-ID: <299552.c2039273897@nixpkgs.nixlore.dev>
In-Reply-To: <299552@nixpkgs.nixlore.dev>
References: <299552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299552#issuecomment-2039273897
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-299552-to-release-23.11 origin/release-23.11
cd .worktree/backport-299552-to-release-23.11
git switch --create backport-299552-to-release-23.11
git cherry-pick -x b6f7ac6249a0ceb424b3d503b214f1dc3859952d 60d5c00005150473b5c5d1dd6276eec311c264d1 a76795da9a23fea41cda73ee7c6439dfa81e5854 ff1203ea7c1004b22cbd2a3d966f3b8de6dd2857 4f6f827c98a6808ed9d55b76ef35902189ceaaa1 810348fab3a624a36ea9c1f46751cc4ca41cad7e
```
