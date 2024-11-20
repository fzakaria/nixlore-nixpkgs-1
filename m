From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Wed, 20 Nov 2024 13:03:15 +0000
Message-ID: <355053.rc1850281135@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1849847398@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1849847398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1850281135
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-config-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-config-hook.sh
> @@ -0,0 +1,30 @@
> +yarnBerryConfigHook(){
> +    echo "Executing yarnBerryConfigHook"
> +
> +    # Use a constant HOME directory
> +    mkdir -p /tmp/home
> +    export HOME=/tmp/home

> Done

@gador while at it, could you do me a favor and add another commit before the commit titled `fetch-yarn-deps: add yarn-berry support` that will modify the `yarnConfigHook` as well to use `$TMP/home`?
