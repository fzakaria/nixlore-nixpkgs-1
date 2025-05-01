From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/buffybox: 3.2.0-unstable-2025-03-16 -> 3.3.0
Date: Thu, 01 May 2025 04:31:40 +0000
Message-ID: <403179.r2809147425@nixpkgs.nixlore.dev>
In-Reply-To: <403179@nixpkgs.nixlore.dev>
References: <403179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403179#pullrequestreview-2809147425
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  passthru.updateScript = unstableGitUpdater { };
```
probably worth switching back to the default `gitUpdater` now
