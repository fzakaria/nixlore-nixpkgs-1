From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/reviewers: actually ping maintainers when undrafting
Date: Wed, 11 Jun 2025 09:51:06 +0000
Message-ID: <415680.c2962004385@nixpkgs.nixlore.dev>
In-Reply-To: <415680@nixpkgs.nixlore.dev>
References: <415680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415680#issuecomment-2962004385
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The backports failed with this:
> 
> ```
> To https://github.com/NixOS/nixpkgs
>  ! [remote rejected]     backport-415680-to-release-24.11 -> backport-415680-to-release-24.11 (refusing to allow a GitHub App to create or update workflow `.github/workflows/periodic-merge-24h.yml` without `workflows` permission)
> ```

Ran into the [same issue in nixvim](https://github.com/nix-community/nixvim/issues/3429). The weird thing was that most of the time workflow changes _could_ be pushed, but occasionally we would see this error.

We haven't had the new permissions on our nixvim-ci app long enough to know if it is fixed, but based on the docs it should be.
