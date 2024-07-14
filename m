From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: document onboarding maintainer
Date: Sun, 14 Jul 2024 18:56:41 +0000
Message-ID: <327177.rc1677187710@nixpkgs.nixlore.dev>
In-Reply-To: <327177.patch.ab9078d49fdd@nixpkgs.nixlore.dev>
References: <327177@nixpkgs.nixlore.dev> <327177.patch.ab9078d49fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327177#discussion_r1677187710
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/docs/ONBOARDING_MAINTAINER.md b/pkgs/applications/networking/cluster/k3s/docs/ONBOARDING_MAINTAINER.md
> @@ -0,0 +1,45 @@
> [...]
> +
> +To merge code, you need to be a commiter, or use the merge-bot, but currently the merge-bot only works for packages located at `pkgs/by-name/`, which means, K3s still need to be migrated there before you can use merge-bot for merging. As a non-commiter, once you have approved a PR you need to forward the request to a commiter. For deciding which commiter, give preference initially to K3s commiters, but any commiter can commit. A commiter usually has a green approval in PRs.
> +
> +K3s's commiters currently are: superherointj, marcusramberg, Mic92.
> +
> +@euank is often silent but still active and has always handled anything dreadful, internal parts of K3s/Kubernetes or architecture things, he initially packaged K3s for nixpkgs, think of him as a last resort, when we fail to accomplish a fix, he comes to rescue us from ourselves.
> +
> +@mic92 stepped up when @superherointj stepped down a time ago, as Mic92 has a broad responsibility in nixpkgs (he is responsible for far too many things already, nixpkgs-reviews, sops-nix, release manager, bot-whatever), we avoid giving him chore work, only pick him as commiter last.

You can also remove me as a maintainer otherwise as I don't have a cluster on nixpkgs-unstable that I can use for testing. I can test stable backports though, also the cluster is probably comparable simple to what people commonly use.
