From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.cmake
Date: Thu, 04 Apr 2024 07:33:46 +0000
Message-ID: <271428.c2036405582@nixpkgs.nixlore.dev>
In-Reply-To: <271428@nixpkgs.nixlore.dev>
References: <271428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271428#issuecomment-2036405582
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on nixos-unstable (57e6b3a9e4ebec5aa121188301f04a6b8c354c9b):

```
$ nix-build . -A pkgsStatic.libiio
(...)
error: builder for '/nix/store/xwabhjadkicb5zhvkgjlpbyflzrjq3b3-avahi-static-x86_64-unknown-linux-musl-0.8.drv' failed with exit code 1;
(...)
error: 1 dependencies of derivation '/nix/store/ix4dnm6dij3iif686gxbrhb2z2fnfd0i-libiio-static-x86_64-unknown-linux-musl-0.24.drv' failed to build
```

... it currently seems to fail to build because avahi can't be built, not cmake.
