From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Tue, 09 Dec 2025 17:19:04 +0000
Message-ID: <376299.rc2603585190@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc1965258306@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc1965258306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2603585190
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

It seems to work with the suggested fix: https://github.com/oven-sh/bun/issues/7956#issuecomment-2750412274
