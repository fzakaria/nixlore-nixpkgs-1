From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk_6: 6.0.417 -> 6.0.418, dotnet-sdk_7: 7.0.404 -> 7.0.405, dotnet-sdk_8: 8.0.100 -> 8.0.101
Date: Wed, 17 Jan 2024 16:17:37 +0000
Message-ID: <280314.c1896145249@nixpkgs.nixlore.dev>
In-Reply-To: <280314@nixpkgs.nixlore.dev>
References: <280314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280314#issuecomment-1896145249
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-280314-to-release-23.11 origin/release-23.11
cd .worktree/backport-280314-to-release-23.11
git switch --create backport-280314-to-release-23.11
git cherry-pick -x 90cdd717e3085ba564b81f2350b9cd83f55ad479 50e760ea3ab6a405a50e354cae15d192ff24919a b7d741627846373e979882c8ce719e8e32621964 3ec033f4e729a4027677ee54a43f0c8fa403a0dc bda77a3bd5f2602bcbbf43b5bbb7b5b3248c155e 3a0626d7fc083188a4805f3749b937df1c4e212b 0d50a327adc31b77a131abaa98cdd3a9c6ec50f2
```
