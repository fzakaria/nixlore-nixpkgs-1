From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Tue, 09 Dec 2025 17:15:12 +0000
Message-ID: <376299.rc2603569943@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc1965258306@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc1965258306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2603569943
X-GitHub-Login: happysalada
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

Dont we essentially have a blocker to merge this until offline support is built into bun ?
