From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Thu, 29 May 2025 18:24:31 +0000
Message-ID: <412102.rc2114514795@nixpkgs.nixlore.dev>
In-Reply-To: <412102.patch.ef1077013b86@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev> <412102.patch.ef1077013b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#discussion_r2114514795
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixpkgs-v2.yml b/.github/workflows/manual-nixpkgs-v2.yml
> @@ -38,4 +36,4 @@ jobs:
>            authToken: '${{ secrets.CACHIX_AUTH_TOKEN }}'
>  
>        - name: Building Nixpkgs manual
> -        run: NIX_PATH=nixpkgs=$(pwd)/untrusted nix-build --option restrict-eval true untrusted/ci -A manual-nixpkgs -A manual-nixpkgs-tests

I don't understand why these changes are needed.
