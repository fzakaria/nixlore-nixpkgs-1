From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 18 Nov 2024 16:20:59 +0000
Message-ID: <355053.rc1846890179@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1846716315@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1846716315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1846890179
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -148,23 +148,6 @@ in
> [...]
> -                "ia32"
> -                "x64"
> -              ];
> -              libc = [
> -                "glibc"
> -                "musl"
> -              ];
> -            };

done
