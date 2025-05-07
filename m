From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.184.10 -> 0.185.15
Date: Wed, 07 May 2025 15:13:20 +0000
Message-ID: <404938.c2858996675@nixpkgs.nixlore.dev>
In-Reply-To: <404938@nixpkgs.nixlore.dev>
References: <404938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404938#issuecomment-2858996675
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is this build issue ?
```
Unpacking to /nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/reqwest-0.11.27
Unpacking to /nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/reqwest-0.12.15
Copying to /nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/reqwest-0.12.15
Traceback (most recent call last):
  File "/nix/store/j8vmynm6m361ai674awq2l43gqyjqh8j-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 349, in <module>
    main()
  File "/nix/store/j8vmynm6m361ai674awq2l43gqyjqh8j-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 345, in main
    subcommand_func()
  File "/nix/store/j8vmynm6m361ai674awq2l43gqyjqh8j-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 337, in <lambda>
    "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/j8vmynm6m361ai674awq2l43gqyjqh8j-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 294, in create_vendor
    copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
  File "/nix/store/j8vmynm6m361ai674awq2l43gqyjqh8j-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 233, in copy_and_patch_git_crate_subtree
    shutil.copytree(crate_tree, crate_out_dir, ignore=ignore_func)
  File "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/shutil.py", line 600, in copytree
    return _copytree(entries=entries, src=src, dst=dst, symlinks=symlinks,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/shutil.py", line 498, in _copytree
    os.makedirs(dst, exist_ok=dirs_exist_ok)
  File "<frozen os>", line 225, in makedirs
FileExistsError: [Errno 17] File exists: '/nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/reqwest-0.12.15'
error: builder for '/nix/store/8505v76g1swshr3fh0gwrzl0gngrcm40-zed-editor-0.185.10-vendor.drv' failed with exit code 1;
       last 25 log lines:
       > Unpacking to /nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/regex-syntax-0.6.29
       > Unpacking to /nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/regex-syntax-0.8.5
       > Unpacking to /nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/rend-0.4.2
       > Unpacking to /nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/reqwest-0.11.27
       > Unpacking to /nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/reqwest-0.12.15
       > Copying to /nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/reqwest-0.12.15
       > Traceback (most recent call last):
       >   File "/nix/store/j8vmynm6m361ai674awq2l43gqyjqh8j-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 349, in <module>
       >     main()
       >   File "/nix/store/j8vmynm6m361ai674awq2l43gqyjqh8j-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 345, in main
       >     subcommand_func()
       >   File "/nix/store/j8vmynm6m361ai674awq2l43gqyjqh8j-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 337, in <lambda>
       >     "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
       >                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/j8vmynm6m361ai674awq2l43gqyjqh8j-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 294, in create_vendor
       >     copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
       >   File "/nix/store/j8vmynm6m361ai674awq2l43gqyjqh8j-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 233, in copy_and_patch_git_crate_subtree
       >     shutil.copytree(crate_tree, crate_out_dir, ignore=ignore_func)
       >   File "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/shutil.py", line 600, in copytree
       >     return _copytree(entries=entries, src=src, dst=dst, symlinks=symlinks,
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/shutil.py", line 498, in _copytree
       >     os.makedirs(dst, exist_ok=dirs_exist_ok)
       >   File "<frozen os>", line 225, in makedirs
       > FileExistsError: [Errno 17] File exists: '/nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/reqwest-0.12.15'
       For full logs, run 'nix log /nix/store/8505v76g1swshr3fh0gwrzl0gngrcm40-zed-editor-0.185.10-vendor.drv'.
error: 1 dependencies of derivation '/nix/store/4rqin9xh90ndd9jvsrgx0pwg8l8bh9d8-zed-editor-0.185.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/blhkg43sgxyl0sqwkp9rjl0wvgbj5zkk-zed-editor-0.185.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c14sqxlmmnk5s30mpa3pxabcgcyzicim-zed-editor-0.185.10-test-version.drv' failed to build
error: build of '/nix/store/4rqin9xh90ndd9jvsrgx0pwg8l8bh9d8-zed-editor-0.185.10.drv', '/nix/store/blhkg43sgxyl0sqwkp9rjl0wvgbj5zkk-zed-editor-0.185.10.drv', '/nix/store/c14sqxlmmnk5s30mpa3pxabcgcyzicim-zed-editor-0.185.10-test-version.drv' failed
```
