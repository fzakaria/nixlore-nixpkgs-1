From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] GNOME updates 2024-02-10
Date: Sun, 11 Feb 2024 10:32:22 +0000
Message-ID: <287766.c1937537591@nixpkgs.nixlore.dev>
In-Reply-To: <287766@nixpkgs.nixlore.dev>
References: <287766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287766#issuecomment-1937537591
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-287766-to-release-23.11 origin/release-23.11
cd .worktree/backport-287766-to-release-23.11
git switch --create backport-287766-to-release-23.11
git cherry-pick -x a2cb4080a480325071b88aa867137410fc80d486 85bb533a97d8280b415cab625f9dcfbc616f7ee4 5f0daae6c0f0c787ba69aaf51b080e0b448f2a12 f62b86fc4605eaded0829d30fc3f78d41fe31105 cae23c3edbb207c809ed3eaeac44d7dda6639019 1182a3e5b61fb9fc61c242ba52a86b84fbda80a8 bd32fc07f950770c8cf8b2a4acbdda4243340823 6a92abeeeb9e9a889ac902ef95274f2a846bf5bf
```
