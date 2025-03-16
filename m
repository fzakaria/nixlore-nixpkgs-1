From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Sun, 16 Mar 2025 06:32:13 +0000
Message-ID: <356882.c2727223356@nixpkgs.nixlore.dev>
In-Reply-To: <356882@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#issuecomment-2727223356
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356882-to-release-24.11 origin/release-24.11
cd .worktree/backport-356882-to-release-24.11
git switch --create backport-356882-to-release-24.11
git cherry-pick -x c3e2dace1a02015541349a0ebc33b11c5b5c4b0a 3601d5e8a6356972f53c6f865d2b3bacf7e69c35 3f66e7e71cf70816e76e0e1eb153f803ffefc6d0 75cf9bd326d0ec07bcdb62573e8cf0dcf50c244f b168e51ab17d501eb9d8e8b8e354e571f45a7621 b00b098ce9e99447d6b3228d6c5ee8f0d1548b4e 5ccb66d56b0b6c70df2bfbd6e4c807f4da5a6d10 a5dcac83dfc22bd3dc694d421db958e8a79662cb 7bdcfa1db80e063d68242037aacf753ef01df5a6 c303ae59c7bbe614aea8b585bdaca20f33f79392 4b3bacf9bd34bd14947897369781c5c8afa2c83e
```
