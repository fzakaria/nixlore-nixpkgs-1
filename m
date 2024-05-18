From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 18 May 2024 21:42:09 +0000
Message-ID: <290715.rc1605900864@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1605894922@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1605894922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605900864
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
> @@ -1,7 +1,8 @@
>  { lib
> +, stdenvNoCC
>  , fetchurl
> +, mkFetchPnpmDeps
>  , nodejs
> -, stdenvNoCC

> Unnecessary change in the `fetchPnpmDeps: init` commit.

Was commenting an outdated version of the PR.
