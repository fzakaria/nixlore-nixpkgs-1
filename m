From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discord: format, update discord-canary and discord-ptb, refactor meta
Date: Sun, 13 Oct 2024 08:52:52 +0000
Message-ID: <347313.c2408889728@nixpkgs.nixlore.dev>
In-Reply-To: <347313@nixpkgs.nixlore.dev>
References: <347313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347313#issuecomment-2408889728
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-347313-to-release-24.05 origin/release-24.05
cd .worktree/backport-347313-to-release-24.05
git switch --create backport-347313-to-release-24.05
git cherry-pick -x 84e88c59eebf2665681cb18226420d10b8bcd6ef b7248fa4ca43a9eab3cd38124715c76ac501d0f1 483b696bc35e5fc81d19f2ef1489172d89387b36 d7c3bc45e5fae125e1d8f13bd72c80cb12f960d7 ad01515d064125998ca2174d5ebc8beff18470c4 209450e50fc1e345d197ab5934fe2cc716b45ed0 403b09768a7376fff6a4861d94bb0a83591524d5 db661a422d8ed7a0a048850a185db62f69141770 f5627723fb1905c4da936a93fb16ea6ee0f648ba
```
