From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 11 Nov 2024 18:33:03 +0000
Message-ID: <355053.rc1837059856@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1836939084@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1836939084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837059856
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -131,23 +134,68 @@ in
> [...]
> +                  [ prefetch-yarn-deps ]
> +                else if (yarnVersion == 3) then
> +                  [ yarn-berry3 ]
> +                else if (yarnVersion == 4) then
> +                  [ yarn-berry4 ]
> +                else
> +                  [ ]
> +              );

thanks!
