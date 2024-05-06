From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Mon, 06 May 2024 08:50:11 +0000
Message-ID: <290715.rc1590717994@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1590332425@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1590332425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590717994
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -0,0 +1,44 @@
> [...]
> +    if [ -n "${pnpmRoot-}" ]; then
> +      popd
> +    fi
> +
> +    echo "Finished pnpmConfigHook"
> +}
> +
> +postConfigureHooks+=(pnpmConfigHook)

> I personally felt like the configuration step is more fitting, but I am not sure tbh.

I think it can stay as it is.
