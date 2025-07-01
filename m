From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 03:03:08 +0000
Message-ID: <421104.rc2176319262@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2176319262
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -236,133 +242,123 @@ git push origin feature --force-with-lease
> [...]
> 
> -After a pull request is merged, it eventually makes it to the [official Hydra CI](https://hydra.nixos.org/).
> -Hydra regularly evaluates and builds Nixpkgs, updating [the official channels](https://channels.nixos.org/) when specific Hydra jobs succeeded.
> -See [Nix Channel Status](https://status.nixos.org/) for the current channels and their state.
> -Here's a brief overview of the main Git branches and what channels they're used for:
> +After a pull request is merged, it eventually makes it to [Hydra](https://hydra.nixos.org).
> +Hydra regularly evaluates and builds Nixpkgs, updating [the official channels](https://channels.nixos.org) when their jobs succeed.
> +See [Nix Channel Status](https://status.nixos.org) for the current channels and their state.

```suggestion
Hydra regularly evaluates and builds Nixpkgs, updating [the official channels](https://channels.nixos.org) when their jobs succeed.
See [Nix Channel Status](https://status.nixos.org) for the current channel states.
```
