From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Wed, 20 Nov 2024 15:49:17 +0000
Message-ID: <355053.rc1850568060@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1849863680@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1849863680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1850568060
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -174,6 +210,28 @@ in
>      };
>    } ./yarn-config-hook.sh;
>  
> +  yarnBerry3ConfigHook = makeSetupHook {

I mean we could easily just make these as aliases. But agree that this couls be done in another PR.
