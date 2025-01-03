From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace direct PR references to commits in patches
Date: Fri, 03 Jan 2025 21:32:16 +0000
Message-ID: <370724.rc1902182952@nixpkgs.nixlore.dev>
In-Reply-To: <370724.rc1902180854@nixpkgs.nixlore.dev>
References: <370724@nixpkgs.nixlore.dev> <370724.rc1902180854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370724#discussion_r1902182952
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -102,11 +102,9 @@ let
>          ]
>          ++ lib.optionals (lib.versionOlder version "1.2.0") [
>          # add support for DWARF5 debuginfo, fixes builds on recent compilers
> -        # the PR is 8 commits from 2019, so just fetch the whole thing
> -        # and hope it doesn't change

Oh nixpkgs no longer ships anything older 1.2, I remove it then
