From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graylog-5_2: 5.2.7 -> 5.2.9
Date: Mon, 22 Jul 2024 23:32:42 +0000
Message-ID: <327730.c2243982058@nixpkgs.nixlore.dev>
In-Reply-To: <327730@nixpkgs.nixlore.dev>
References: <327730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327730#issuecomment-2243982058
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-327730-to-release-24.05 origin/release-24.05
cd .worktree/backport-327730-to-release-24.05
git switch --create backport-327730-to-release-24.05
git cherry-pick -x 7a8a2eead7072ad66fb203eac21cb9d8d86ac110 aabff57ea6ccd808bc4257cbe70adaa9ed3b4641
```
