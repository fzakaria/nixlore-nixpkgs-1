From: "znd4" <znd4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.12.6 -> 2.13.1; add fish completions
Date: Fri, 22 Nov 2024 22:32:40 +0000
Message-ID: <358264.rc1854804170@nixpkgs.nixlore.dev>
In-Reply-To: <358264.patch.7bdcb64af8b6@nixpkgs.nixlore.dev>
References: <358264@nixpkgs.nixlore.dev> <358264.patch.7bdcb64af8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358264#discussion_r1854804170
X-GitHub-Login: znd4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
> @@ -27,10 +27,10 @@ buildGoModule rec {
> [...]
>        "-X ${package_url}.gitTag=${src.rev}"
>        "-X ${package_url}.gitTreeState=clean"
> -      "-X ${package_url}.kubectlVersion=v0.24.2"
> +      "-X ${package_url}.kubectlVersion=v0.31.2"
>        # NOTE: Update kubectlVersion when upgrading this package with
> -      # https://github.com/argoproj/argo-cd/blob/v${version}/go.mod#L95
> -      # Per https://github.com/argoproj/argo-cd/blob/master/Makefile#L18
> +      # https://github.com/search?q=repo%3Aargoproj%2Fargo-cd+%22k8s.io%2Fkubectl%22+path%3Ago.mod&type=code

Made this change b.c. it felt like it'll become stale less often. Happy to stick with the older links though.

Also, it'd be really nice if github search links could include versions
