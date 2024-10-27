From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-filter-repo: refactor
Date: Sun, 27 Oct 2024 15:31:44 +0000
Message-ID: <351596.r2397576984@nixpkgs.nixlore.dev>
In-Reply-To: <351596@nixpkgs.nixlore.dev>
References: <351596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351596#pullrequestreview-2397576984
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change separates Python-only build dependencies to `build-system` and non-Python build deps to `nativeBuildInputs`, as per the [guidelines](https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters).

Result of `nixpkgs-review pr 351596` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- b4
- b4.dist
- git-filter-repo (python312Packages.git-filter-repo)
- git-filter-repo.dist (python312Packages.git-filter-repo.dist)
- git-privacy
- git-privacy.dist
- git-relevant-history
- git-relevant-history.dist
- ki
- ki.dist
- python311Packages.git-filter-repo
- python311Packages.git-filter-repo.dist

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
