From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 07:29:45 +0000
Message-ID: <318015.rc1632714887@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1632438140@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1632438140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1632714887
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -150,4 +147,7 @@ in
>          );
>      in
>      lib.setFunctionArgs f (lib.functionArgs f) // { inherit tests; };
> +in
> +{
> +  inherit fixup-yarn-lock prefetch-yarn-deps fetchYarnDeps;

And now I reverted to the same scheme that was before.
