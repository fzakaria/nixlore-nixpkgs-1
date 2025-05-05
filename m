From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add preFetch hook
Date: Mon, 05 May 2025 21:49:42 +0000
Message-ID: <404488.c2852417363@nixpkgs.nixlore.dev>
In-Reply-To: <404488@nixpkgs.nixlore.dev>
References: <404488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404488#issuecomment-2852417363
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current use case, which is never going to be appropriate for replacing the existing `git` package if only because it'd introduce bootstrap problems (can't build `git` without `git`...), but which I'm planning on using to run regular tests to spot regressions or other packaging issues on the various upstream Git branches.

https://github.com/me-and/nixpkgs/blob/git-tip/pkgs/by-name/gi/git-tip/package.nix
