From: "rafaelsgirao" <rafaelsgirao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Fri, 22 Mar 2024 16:26:23 +0000
Message-ID: <290715.rc1535856523@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1535856523
X-GitHub-Login: rafaelsgirao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -0,0 +1,36 @@
> +# shellcheck shell=bash
> +
> +pnpmConfigHook() {
> +    echo "Executing pnpmConfigHook"
> +
> +    if [ -z "${pnpmDeps-}" ]; then
> +        echo "Error: 'npmDeps' should be set when using npmConfigHook."

```suggestion
        echo "Error: 'pnpmDeps' should be set when using pnpmConfigHook."
```
