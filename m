From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Mon, 10 Feb 2025 02:16:21 +0000
Message-ID: <380265.c2646773491@nixpkgs.nixlore.dev>
In-Reply-To: <380265@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#issuecomment-2646773491
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: 1 dependencies of derivation '/nix/store/2sazgs80789wdzlzfcf1qfjmgwnypn05-rustdesk-1.3.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4541cg9l1df0l0jisl8nsbdp9vynh0yc-review-shell.drv' failed to build
┏━ 1 Errors:
 ⋮
┃        >     subcommand_func()
┃        >   File "/nix/store/d3af823bxi37syklw5hl4dvdxwqrvmjp-fetch-cargo-vendor-util/bin/fetch-…
┃        >     "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv…
┃        >                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^…
┃        >   File "/nix/store/d3af823bxi37syklw5hl4dvdxwqrvmjp-fetch-cargo-vendor-util/bin/fetch-…
┃        >     cargo_lock_toml = load_toml(lockfile_path)
┃        >                       ^^^^^^^^^^^^^^^^^^^^^^^^
┃        >   File "/nix/store/d3af823bxi37syklw5hl4dvdxwqrvmjp-fetch-cargo-vendor-util/bin/fetch-…
┃        >     with open(path, "rb") as f:
┃        >          ^^^^^^^^^^^^^^^^
┃        > FileNotFoundError: [Errno 2] No such file or directory: 'Cargo.lock'
┃        For full logs, run 'nix log /nix/store/wwx7ndfld1zwzwg59qwyvf9sqnrylglx-rustdesk-1.3.7-v…
```
