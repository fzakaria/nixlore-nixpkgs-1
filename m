From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Fri, 24 May 2024 13:35:46 +0000
Message-ID: <312811.c2129554832@nixpkgs.nixlore.dev>
In-Reply-To: <312811@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#issuecomment-2129554832
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-312811-to-release-23.11 origin/release-23.11
cd .worktree/backport-312811-to-release-23.11
git switch --create backport-312811-to-release-23.11
git cherry-pick -x b57aa88291910689aeaa83ff40dd02c50ab8199b 4e353b67f667766b1c6489f23c20b920ab0c82f5 e8c66dc41dd95c70718ba9f5ab34e9ebe23e49c4
```
