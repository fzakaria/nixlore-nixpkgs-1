From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sun, 01 Sep 2024 07:14:31 +0000
Message-ID: <328544.rc1739991919@nixpkgs.nixlore.dev>
In-Reply-To: <328544.rc1739920720@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.rc1739920720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1739991919
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
> @@ -0,0 +1,68 @@
> [...]
> +        --non-interactive \
> +        --offline
> +
> +    mkdir -p "$packageOut"
> +    tar -xzf "$TMPDIR/$packageName.dist.tgz" \
> +        -C "$packageOut" \
> +        --strip-components 1 \
> +        package/

Mentioning https://github.com/NixOS/nixpkgs/issues/254369 here, and marking conversation as resolved.
