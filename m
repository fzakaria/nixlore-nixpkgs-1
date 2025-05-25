From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 2025.5.2 -> 2025.5.3
Date: Sun, 25 May 2025 13:18:32 +0000
Message-ID: <410354.c2907822173@nixpkgs.nixlore.dev>
In-Reply-To: <410354@nixpkgs.nixlore.dev>
References: <410354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410354#issuecomment-2907822173
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-410354-to-release-25.05 origin/release-25.05
cd .worktree/backport-410354-to-release-25.05
git switch --create backport-410354-to-release-25.05
git cherry-pick -x ae1a9fd15dabcf9f226fc95374a7d6099fe8fb7b 7d7e1dd5a3e911498e5ef680e975edb497326855 2e09de2007eca924bb45e4f3328d77cde71bc8a3 6edb0dd30bca2b69a2003becee5310b1883c9fd0 2bfe49e3973641f38e0b6f8a8b37f17f4d3a3dee babb4f7fe7d809138126470eef373c23004752d8 f3d50d54764475ce675ffb9291365c4a732089ae
```
