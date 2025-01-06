From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_cargo-hakari:_0.9.33_=E2=86=92_0.9.35?=
Date: Mon, 06 Jan 2025 13:50:33 +0000
Message-ID: <371399.rc1904175608@nixpkgs.nixlore.dev>
In-Reply-To: <371399.patch.3833a4ca0988@nixpkgs.nixlore.dev>
References: <371399@nixpkgs.nixlore.dev> <371399.patch.3833a4ca0988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371399#discussion_r1904175608
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-hakari/package.nix b/pkgs/by-name/ca/cargo-hakari/package.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "0.9.35";
>  
>    src = fetchFromGitHub {
>      owner = "guppy-rs";
>      repo = "guppy";
>      rev = "cargo-hakari-${version}";
> -    sha256 = "sha256-oJZiGXsOl00Bim/olYYSqt/p3j6dTw25IURcwdXYrAo=";
> +    sha256 = "sha256-xMgNk82U32AtMeZJ8v2M0faHLAPkXrdIJHwOJcqE9m8=";

```
error: hash mismatch in fixed-output derivation '/nix/store/yq4m71a5lmfxjz0qrr9a6ccxcj58292g-source.drv':
         specified: sha256-xMgNk82U32AtMeZJ8v2M0faHLAPkXrdIJHwOJcqE9m8=
            got:    sha256-+IjtK4kSm2vThgIxDsBLpoh0j9cDhhEqI6Hr2BmC7hc=
error: 1 dependencies of derivation '/nix/store/b5hfzv01rhdczwqhxkk5qd63ay87y79m-cargo-hakari-0.9.35-vendor.tar.gz.drv' failed to build
error: 2 dependencies of derivation '/nix/store/vvmw3i2j7pjfk3qyls2qakbbflhrxmbc-cargo-hakari-0.9.35.drv' failed to build
error: 1 dependencies of derivation '/nix/store/09c934x64sh5r66if5gqvsv354qbwsds-review-shell.drv' failed to build
```

The src hash of guppy-rs may be incorrect.
