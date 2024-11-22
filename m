From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Fri, 22 Nov 2024 12:21:36 +0000
Message-ID: <355053.rc1853832432@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1849863680@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1849863680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1853832432
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -174,6 +210,28 @@ in
>      };
>    } ./yarn-config-hook.sh;
>  
> +  yarnBerry3ConfigHook = makeSetupHook {

Ok, lets target that for another PR
