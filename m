From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.05.07.08.02.stable_02 -> 0.2024.05.14.08.01.stable_04
Date: Tue, 21 May 2024 02:00:03 +0000
Message-ID: <312279.c2121564265@nixpkgs.nixlore.dev>
In-Reply-To: <312279@nixpkgs.nixlore.dev>
References: <312279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312279#issuecomment-2121564265
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-312279-to-release-23.11 origin/release-23.11
cd .worktree/backport-312279-to-release-23.11
git switch --create backport-312279-to-release-23.11
git cherry-pick -x cea08a97fd572e8a9c82ab6a3083f9970c2c45e1
```
