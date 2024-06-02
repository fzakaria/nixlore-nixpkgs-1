From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.13.1 -> 3.13.2
Date: Sun, 02 Jun 2024 10:57:57 +0000
Message-ID: <313794.c2143801529@nixpkgs.nixlore.dev>
In-Reply-To: <313794@nixpkgs.nixlore.dev>
References: <313794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313794#issuecomment-2143801529
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-313794-to-release-23.11 origin/release-23.11
cd .worktree/backport-313794-to-release-23.11
git switch --create backport-313794-to-release-23.11
git cherry-pick -x 05a94bb1ad412855da23c8a753e7770c2b39fbc5 a247fc94b421ec47a96ecf4c7939d00926ccfefb 7952d92b82e3cd88e343cc49d5af5753174a76d1
```
