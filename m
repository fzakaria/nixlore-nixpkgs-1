From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update all Firefox/Thunderbird packages
Date: Tue, 29 Oct 2024 23:46:12 +0000
Message-ID: <352161.c2445524181@nixpkgs.nixlore.dev>
In-Reply-To: <352161@nixpkgs.nixlore.dev>
References: <352161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352161#issuecomment-2445524181
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-352161-to-release-24.05 origin/release-24.05
cd .worktree/backport-352161-to-release-24.05
git switch --create backport-352161-to-release-24.05
git cherry-pick -x a8a21202f8be28e1458c7a3b54990beee732a724 2c6f04a8e33124aab47f49a5beda63a11db53829 a6b48a7efd6d3200c35de17270ce209474f90e39 6c2d6f588ee8e4973c7617943d318474cf675989 40a14b93c2bcecbe38d7d99345a80fbcb9119154 2f282693db93cccd3c30bffbeb51e88f6d48e88d 9e89993d2adffd0b54c04b9b30ca745a5a0faa9a cb4dea96971d157dc442a7d512a4902edd69b0fb 2c6fa9c766f6393a943fd40e74701711ac8922bc 136e5478e1e19bb0176536887a979848cb875a0d 82aa5c8df53ee638049e99cd6915a144dad21aba bfef1419463d0cae423f10083316a5a5c35f473e
```
