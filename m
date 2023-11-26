From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Build Nim packages with lockfiles, remove nimPackages
Date: Sun, 26 Nov 2023 10:28:51 +0000
Message-ID: <268685.rc1405371719@nixpkgs.nixlore.dev>
In-Reply-To: <268685.rc1405087083@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev> <268685.rc1405087083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685#discussion_r1405371719
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
> @@ -1,82 +1,73 @@
> [...]
> -## Nim library packages in Nixpkgs {#nim-library-packages-in-nixpkgs}
> -
> +## Lockfiles {#nim-lockfiles}
> +Nim lockfiles are created with the `nim_lk` utility.
> +Run `nim_lk` with the source directory as an argument and it will print a lockfile to stdout.
> +```sh
> +$ cd nixpkgs
> +$ nix run -f . nim_lk -- $(nix eval --raw -f . ttop.src) > pkgs/by-name/tt/ttop/lock.json

If it means writing Python then it's not going to me to implement it.
