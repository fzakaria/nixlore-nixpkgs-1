From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php84Packages.composer: 2.8.1 -> 2.8.4
Date: Fri, 10 Jan 2025 20:15:14 +0000
Message-ID: <372696.c2583966831@nixpkgs.nixlore.dev>
In-Reply-To: <372696@nixpkgs.nixlore.dev>
References: <372696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372696#issuecomment-2583966831
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372696-to-release-24.11 origin/release-24.11
cd .worktree/backport-372696-to-release-24.11
git switch --create backport-372696-to-release-24.11
git cherry-pick -x 097aafd75d76c22eeb6ed5c43c770e50e19c8e5c 8b110c184628ff959a60a6b856bbcc20949ddf0d 709b0eaae01f651fcd8535b4c68fd6b3d61e81b4 7c7fe2ab72c089446b6438b26325ffb284c69e4e d73a407a2bb72d94809b533b329c8654da8456d4 89d2e5eceb52dd9cfeb98b0d3d86a70badf2fae3 0f08212b643e3cb9b38db5838f027753210e7a79 1aeb9801ef6cc324f521a511ff05409227774f84 adab75c7caa20071936ada0766d92adef1f33847
```
