From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 21 Feb 2026 11:34:37 +0000
Message-ID: <376299.rc2836107769@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc1965258306@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc1965258306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2836107769
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
> @@ -0,0 +1,56 @@
> [...]
> +            bunInstallFlags+=("--filter=$ws")
> +        done
> +    fi
> +
> +    runHook preBunInstall
> +
> +    bun install \
> +        --offline \

There is a pr that is submitted that will fix this: https://github.com/oven-sh/bun/pull/26227 for now I will be using the registry route of `--registry=https://localhost`.
