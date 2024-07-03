From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apptainer, singularity: precede system-level bin paths in `defaultPath` and fix `singularity` image running
Date: Wed, 03 Jul 2024 19:56:32 +0000
Message-ID: <306730.c2207115276@nixpkgs.nixlore.dev>
In-Reply-To: <306730@nixpkgs.nixlore.dev>
References: <306730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306730#issuecomment-2207115276
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-306730-to-release-24.05 origin/release-24.05
cd .worktree/backport-306730-to-release-24.05
git switch --create backport-306730-to-release-24.05
git cherry-pick -x 409cbbe61a551410d109b739a5cb0959a2c8db16 f6d9b4b6fc7f376e5f5ecacace951f57c155045c dbcf7cf697c601fc92da45453290b81587b87ef5 c3026ac986b6b21409a0240dcad4a411dad0d419
```
