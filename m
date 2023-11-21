From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{,bin-}unwrapped: 119.0.1 -> 120.0; firefox-esr-115-unwrapped: 115.4.0esr -> 115.5.0esr
Date: Tue, 21 Nov 2023 21:25:50 +0000
Message-ID: <268782.c1821715015@nixpkgs.nixlore.dev>
In-Reply-To: <268782@nixpkgs.nixlore.dev>
References: <268782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268782#issuecomment-1821715015
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-268782-to-release-23.05 origin/release-23.05
cd .worktree/backport-268782-to-release-23.05
git switch --create backport-268782-to-release-23.05
git cherry-pick -x 307f1a287879a84880dbe3569db3400ba17b5e9b c57f739753920e33b3bdde6d20824d6c1e342821 f6169c3bf310a3f4d7f6b4809bd0e5c08871be84
```
