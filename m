From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use new cargo fetcher part 12
Date: Wed, 20 Nov 2024 15:40:57 +0000
Message-ID: <357296.rc1850554537@nixpkgs.nixlore.dev>
In-Reply-To: <357296@nixpkgs.nixlore.dev>
References: <357296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357296#discussion_r1850554537
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chroot-realpath/package.nix b/pkgs/by-name/ch/chroot-realpath/package.nix

```
┃        > Traceback (most recent call last):
┃        >   File "/nix/store/wadx2h6yard87zgvddshm3mx2nimagwc-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 293, in <module>
┃        >     main()
┃        >   File "/nix/store/wadx2h6yard87zgvddshm3mx2nimagwc-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 289, in main
┃        >     subcommand_func()
┃        >   File "/nix/store/wadx2h6yard87zgvddshm3mx2nimagwc-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 280, in <lambda>
┃        >     "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
┃        >                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
┃        >   File "/nix/store/wadx2h6yard87zgvddshm3mx2nimagwc-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 105, in create_vendor_staging
┃        >     cargo_toml = load_toml(lockfile_path)
┃        >                  ^^^^^^^^^^^^^^^^^^^^^^^^
┃        >   File "/nix/store/wadx2h6yard87zgvddshm3mx2nimagwc-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 21, in load_toml
┃        >     with open(path, "rb") as f:
┃        >          ^^^^^^^^^^^^^^^^
┃        > FileNotFoundError: [Errno 2] No such file or directory: 'Cargo.lock'
```
