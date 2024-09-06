From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}{-bin}-unwrapped: 130.0b2 -> 131.0b2
Date: Fri, 06 Sep 2024 20:10:59 +0000
Message-ID: <339997.c2334741916@nixpkgs.nixlore.dev>
In-Reply-To: <339997@nixpkgs.nixlore.dev>
References: <339997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339997#issuecomment-2334741916
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339997-to-release-24.05 origin/release-24.05
cd .worktree/backport-339997-to-release-24.05
git switch --create backport-339997-to-release-24.05
git cherry-pick -x 5012ba27a673b1c59b17e2ee8c99b589b1a876e9 440aae4058bd919d9630fe463b7204c36d935680 7efa791b2612645c83c1b5c35bba0c61b7350019 1bf787aca98c183d60c7d0d323c399796ebe6c8d
```
