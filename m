From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: recommend lockfiles are fetched rather than vendored
Date: Mon, 11 Dec 2023 09:42:10 +0000
Message-ID: <273487.c1849669615@nixpkgs.nixlore.dev>
In-Reply-To: <273487@nixpkgs.nixlore.dev>
References: <273487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273487#issuecomment-1849669615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Higher burden on contributors to find a suitable lockfile host and upload it.
> * Should we codeify a recommended file hosts? Can we tailor and self-host one for nixpkgs?

Also one big problem: if you create a PR with the lockfile and a different person does the next update, that one needs to to rethink this and potentially we open duplicated PRs or use some private repo.

We could have an extra repo which sole purpose is to fetchurl files direc from it.
