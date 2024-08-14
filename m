From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Wed, 14 Aug 2024 05:21:28 +0000
Message-ID: <328544.rc1716324233@nixpkgs.nixlore.dev>
In-Reply-To: <328544.patch.7783e118afc7@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.patch.7783e118afc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1716324233
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -381,6 +381,7 @@ Yarn based projects use a `yarn.lock` file instead of a `package-lock.json` to p
>  
>  - `yarnConfigHook`: Fetches the dependencies from the offline cache and installs them into `node_modules`.
>  - `yarnBuildHook`: Runs `yarn build` or a specified `yarn` command that builds the project.
> +- `yarnInstallHook`: Runs `yarn install --production` to prune dependencies and installs the project into `$out`.

Nit: This commit could be squashed to the 1st commit.
