From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: unstable-2023-11-17 -> 4.0.0-unstable-2024-05-17
Date: Fri, 17 May 2024 03:16:00 +0000
Message-ID: <312296.r2062260674@nixpkgs.nixlore.dev>
In-Reply-To: <312296@nixpkgs.nixlore.dev>
References: <312296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312296#pullrequestreview-2062260674
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Add the unstableGitUpdater update script in `passthru.updateScript` like in https://github.com/NixOS/nixpkgs/commit/f4c64495c45df2df14e2b195e8e737d50a3462a2

```nix
passthru.updateScript = unstableGitUpdater { };
```
