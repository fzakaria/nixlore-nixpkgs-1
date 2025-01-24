From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Fri, 24 Jan 2025 22:30:16 +0000
Message-ID: <376299.rc1929315598@nixpkgs.nixlore.dev>
In-Reply-To: <376299.r2573710290@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.r2573710290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1929315598
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/fetch-deps/bun-config-hook.sh b/pkgs/by-name/bu/bun/fetch-deps/bun-config-hook.sh
> @@ -0,0 +1,50 @@
> [...]
> +    if [ -n "${bunRoot-}" ]; then
> +      popd
> +    fi
> +
> +    echo "Finished bunConfigHook"
> +}
> +
> +postConfigureHooks+=(pnpmConfigHook)

```suggestion
postConfigureHooks+=(bunConfigHook)
```
