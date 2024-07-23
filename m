From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: point to the Matrix Staging room
Date: Tue, 23 Jul 2024 16:26:07 +0000
Message-ID: <329399.rc1688360489@nixpkgs.nixlore.dev>
In-Reply-To: <329399.patch.e820a60e93b6@nixpkgs.nixlore.dev>
References: <329399@nixpkgs.nixlore.dev> <329399.patch.e820a60e93b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329399#discussion_r1688360489
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -379,10 +379,12 @@ See [this section][branch] to know when to use the release branches.
> [...]
>  The staging workflow exists to batch Hydra builds of many packages together.
> +It is coordinated in the [Staging channel](https://matrix.to/#/#staging:nixos.org) on Matrix.
>  
>  It works by directing commits that cause [mass rebuilds][mass-rebuild] to a separate `staging` branch that isn't directly built by Hydra.
>  Regularly, the `staging` branch is _manually_ merged into a `staging-next` branch to be built by Hydra using the [`nixpkgs:staging-next` jobset](https://hydra.nixos.org/jobset/nixpkgs/staging-next).
> -The `staging-next` branch should then only receive direct commits in order to fix Hydra builds.
> +The `staging-next` branch should then only receive changes that fix Hydra builds.
> +If you really want to merge something else into `staging-next`, make sure to ask in the Staging channel first.

```suggestion
The `staging-next` branch should then only receive changes that fix Hydra builds, while **anything else should be asked about in the [Staging Matrix room](https://matrix.to/#/#staging:nixos.org)**.
```

Make it a bit smaller and highlight it
