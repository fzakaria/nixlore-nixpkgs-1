From: "0xdsqr" <0xdsqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 21:46:18 +0000
Message-ID: <414837.rc2134834602@nixpkgs.nixlore.dev>
In-Reply-To: <414837.rc2134826611@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.rc2134826611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134834602
X-GitHub-Login: 0xdsqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/bun-config-hook.sh b/pkgs/build-support/node/fetch-bun-deps/bun-config-hook.sh
> @@ -0,0 +1,144 @@
> [...]
> +
> +    # Install dependencies from the offline cache
> +    # Using the bunfig.toml for configuration
> +    bun install \
> +        --frozen-lockfile \
> +        --no-progress \
> +        --no-save \
> +        --offline \

Hey, thanks for the detailed feedback, i built this to learn a bit, but now i'm fairly invested, so i appreciate it The `--offline` was a sanity check for me, i'm in debug phase right now (i'm pretty sure i'm getting killed by the node_moduels stuff). I saw the last comment here, https://github.com/oven-sh/bun/issues/7956, but have not had time to go through and try. Will go through rest of your feedback, to see if there is a fun way to make it work I guess.
