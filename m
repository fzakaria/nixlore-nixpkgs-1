From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Wed, 26 Jun 2024 02:54:38 +0000
Message-ID: <322512.rc1653855523@nixpkgs.nixlore.dev>
In-Reply-To: <322512.patch.b33ac05d043c@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev> <322512.patch.b33ac05d043c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#discussion_r1653855523
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -0,0 +1,12 @@
> [...]
> +This directory contains files to support CI, such as [GitHub Actions](https://github.com/NixOS/nixpkgs/tree/master/.github/workflows) and [Ofborg](https://github.com/nixos/ofborg).
> +This is in contrast with [`maintainers/scripts`](`../maintainers/scripts`) which is for human use instead.
> +
> +## Pinned Nixpkgs
> +
> +CI may need certain packages from Nixpkgs.
> +In order to ensure that the needed packages are generally available without building,
> +[`pinned-nixpkgs.json`](./pinned-nixpkgs.json) contains pins a Nixpkgs version tested by Hydra.

```suggestion
[`pinned-nixpkgs.json`](./pinned-nixpkgs.json) contains a pinned Nixpkgs version tested by Hydra.
```
