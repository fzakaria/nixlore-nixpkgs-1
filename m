From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_martin:_0.9.1_=E2=86=92_1.4.0?=
Date: Sat, 09 Dec 2023 21:32:23 +0000
Message-ID: <267315.c1848701800@nixpkgs.nixlore.dev>
In-Reply-To: <267315@nixpkgs.nixlore.dev>
References: <267315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267315#issuecomment-1848701800
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either patch these binaries, patch martin to not use this crate, or symlink our binaries (from `buildPackages`) into the respective directories.

I've tried to patch the binary or symlink to nixpkgs `protoc`, but I've got:
```sh
martin> error: the listed checksum of `/build/martin-0.11.3-vendor.tar.gz/protoc-bin-vendored-linux-x86_64/bin/protoc` has changed:
martin> expected: 239cd7cc1888c8855bc2a7ed571d4af3cb9d255fde86b78c1fc1cdabf9248c14
martin> actual:   636f4f115e97302cda39133d3714414ea41cfd5c415d9da2c060e080fd3e8775
martin> directory sources are not intended to be edited, if modifications are required then it is recommended that `[patch]` is used with a forked copy of the source
```
`cargoHash` remained the same.
