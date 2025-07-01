From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 03:17:49 +0000
Message-ID: <421104.rc2176329514@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2176329514
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -375,16 +371,16 @@ It is coordinated in the [Staging room](https://matrix.to/#/#staging:nixos.org)
> [...]
>  Regularly, the `staging` branch is _manually_ merged into a `staging-next` branch to be built by Hydra using the [`nixpkgs:staging-next` jobset](https://hydra.nixos.org/jobset/nixpkgs/staging-next).
>  The `staging-next` branch should then only receive changes that fix Hydra builds; **for anything else, ask the [Staging room](https://matrix.to/#/#staging:nixos.org) first**.
> -Once it is verified that there are no major regressions, it is merged into `master` using [a pull request](https://github.com/NixOS/nixpkgs/pulls?q=head%3Astaging-next).
> -This is done manually in order to ensure it's a good use of Hydra's computing resources.
> -By keeping the `staging-next` branch separate from `staging`, this batching does not block developers from merging changes into `staging`.
> +Once it is verified that there are no major regressions, `staging-next` is merged into `master` using [a pull request](https://github.com/NixOS/nixpkgs/issues?q=label%3A%224.workflow%3A%20staging%22).
> +This is done manually to ensure it's a good use of Hydra's computing resources.
> +By keeping the `staging-next` branch separate from `staging`, this does not block developers from merging changes into `staging`.

This sentence is unwieldy. 
```suggestion
Since `staging-next` is separate from `staging`, you may merge changes changes into `staging` at any time.
```
I'd love to somehow work the mental hook "block" into the sentence however.

Perhaps?
```suggestion
Since `staging-next` is separate from `staging`, we do not block developers from merging changes into `staging`.
```
