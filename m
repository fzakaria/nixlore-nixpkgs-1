From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/meta: Mention --version as a good usecase for installCheckPhase
Date: Thu, 30 May 2024 12:14:23 +0000
Message-ID: <315616.rc1620596359@nixpkgs.nixlore.dev>
In-Reply-To: <315616.patch.0aa9043370cc@nixpkgs.nixlore.dev>
References: <315616@nixpkgs.nixlore.dev> <315616.patch.0aa9043370cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315616#discussion_r1620596359
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -125,17 +125,38 @@ $ cd path/to/nixpkgs
>  $ nix-build -A your-package.tests
>  ```
>  
> +Note that Hydra and [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review) don't build these derivations by default, but they are useful pointers for Nixpkgs' CI ([`@ofborg`](https://github.com/NixOS/ofborg)) that may help identify issues when changes such as version bumps are directly made to the package.

```suggestion
Note that Hydra and [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review) don't build these derivations by default, and that ([`@ofborg`](https://github.com/NixOS/ofborg)) only builds them when evaluating PRs for that particular package (or when manually instructed).
```
