From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Thu, 29 May 2025 18:57:37 +0000
Message-ID: <412102.rc2114565228@nixpkgs.nixlore.dev>
In-Reply-To: <412102.rc2114514795@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev> <412102.rc2114514795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#discussion_r2114565228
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

I'm fine with removing it -- I just didn't understand. The pinned tarball being unavailable in restricted eval makes sense, and the removal here makes sense.

> Why did we restrict eval?

Likely we were in some different world then. I'm fine removing it.
