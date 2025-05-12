From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron{-source,-bin,-chromedriver}: updates
Date: Mon, 12 May 2025 06:43:04 +0000
Message-ID: <405337.c2871068001@nixpkgs.nixlore.dev>
In-Reply-To: <405337@nixpkgs.nixlore.dev>
References: <405337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405337#issuecomment-2871068001
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-405337-to-release-24.11 origin/release-24.11
cd .worktree/backport-405337-to-release-24.11
git switch --create backport-405337-to-release-24.11
git cherry-pick -x e770d9332904de5cdba9e2d2a513c1177dd8f213 c6c6ce650e000462eae70e0888749cee45fb32b7 39926be5701ed711624702146222aed8b5048e13 5f951320654ce01a5527745b46c1ae84ff6c54c1 b913c75fd1e9b979122f57e0a9bc30e207702c2e 4f5c81b149f5956a2d877c63bc1c51f2b85315ee c6b4255b1554d0151b0bab859358dd6932b7716b 5fe363a61727ee3e67d116ea2e290d9961940175 496fcd4aee87310664b122da5ab7a5568c52e8a2
```
