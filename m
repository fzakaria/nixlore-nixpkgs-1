From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undocker: 1.0.4 -> 1.2.2
Date: Fri, 10 May 2024 12:23:03 +0000
Message-ID: <310567.r2049966290@nixpkgs.nixlore.dev>
In-Reply-To: <310567@nixpkgs.nixlore.dev>
References: <310567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310567#pullrequestreview-2049966290
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.
- Just as a sanity check, I verified that the repo move seems legit. [The upstream](https://sr.ht/~motiejus/undocker/) links to the new location, and the PR author is the maintainer. So that looks good.
- Tested under x86_64-linux by using `podman image save > redis-all.tar docker.io/redis` followed by `nix run .#undocker -- ./redis-all.tar ./redis.tar`. The resulting tarball looks good.
- The diff itself LGTM from a Nix standpoint.

Reviewed-by: jchv <jchv@users.noreply.github.com>
