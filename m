From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable enforcement of `pkgs/by-name` for new packages (by updating the pinned version)
Date: Fri, 19 Jan 2024 12:33:42 +0000
Message-ID: <281835.c1900335873@nixpkgs.nixlore.dev>
In-Reply-To: <281835@nixpkgs.nixlore.dev>
References: <281835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281835#issuecomment-1900335873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what you mean, those validation errors shouldn't occur if you removed nodejs. And I can't see anything relating to nodejs in that PR.

I am [reverting a removal in my branch](https://github.com/NixOS/nixpkgs/commit/87026955eb45165770351e770e40860b757d4ec6#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22) on top of that PR , so there is a new package added and the script fails like expected.

> The `rev` that gets updated in this PR is only used for the version of the nixpkgs-check-by-name tool. It only needs to be updated if the tooling changed in any significant way and we want to update CI to use those changes.

I confused that with the reference point the tool is comparing to was.

---

I just have ~~1~~ 3 tiny questions left: What would be the workflow if e.g. a new version of nodejs would be added? Do would now need to go to pkgs-by-name? Also would the CI then fail for all PRs until nixos-unstable moved?
