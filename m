From: "gesperon" <gesperon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universal-android-debloater: unstable-2023-04-10
Date: Thu, 16 Nov 2023 21:10:31 +0000
Message-ID: <267729.c1815320262@nixpkgs.nixlore.dev>
In-Reply-To: <267729@nixpkgs.nixlore.dev>
References: <267729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267729#issuecomment-1815320262
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to bring the Cargo.lock file to nixpkgs? My hunch is because of this:
> 
> ```
>    … while realising the context of path '/nix/store/lbx1cg1fkg2j8hpp6cggr63s3xpy46a6-source/Cargo.lock'
> 
>        at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/build-support/rust/import-cargo-lock.nix:45:10:
> 
>            44|     if lockFile != null
>            45|     then builtins.readFile lockFile
>              |          ^
>            46|     else args.lockFileContents;
> 
>        error: path '/nix/store/kbpb2pz9n5h5vgi2kk1b867xvi93j0lh-source.drv' is not valid
> ```

I added the Cargo.lock to nixpkgs, lets see when ofborg-eval runs. 

EDIT: still fails
