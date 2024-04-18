From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Electron updates
Date: Thu, 18 Apr 2024 18:10:08 +0000
Message-ID: <304890.c2064800543@nixpkgs.nixlore.dev>
In-Reply-To: <304890@nixpkgs.nixlore.dev>
References: <304890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304890#issuecomment-2064800543
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-304890-to-release-23.11 origin/release-23.11
cd .worktree/backport-304890-to-release-23.11
git switch --create backport-304890-to-release-23.11
git cherry-pick -x e121c4fbe19489519ab4ce1ef59709b3711959a0 8a17f593ee4771706d83551a4ea3d47d082e6575 09c8e2d20e2dde2420c7ac8747bb3c2e515e0be6 a6c54dc76b4747d3f2b2d3d75d7b59f474cc7df0 e748af9e1efb66b9e4df64a83a0980b3b5abfa6e
```
