From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] barebox: undrop & update code
Date: Thu, 02 Jul 2026 11:09:25 +0000
Message-ID: <416994.c4865043839@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994#issuecomment-4865043839
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you squash the commits in this PR, so we an avoid having commits that don't build, which can break `git bisect` type operations.

Not keen on squashing, since that kind of removes the point of bisecting. I fixed up the individual commits to be buildable, can be verified with:
```shell
git rebase -i --exec "nix-build -A bareboxTools" e73de5be04e0eff4190a1432b946d469c794e7b4
```
with this branch checked out.
