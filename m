From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-secrets: 10.4 -> 11.1.1
Date: Thu, 15 May 2025 12:54:25 +0000
Message-ID: <397715.c2883714750@nixpkgs.nixlore.dev>
In-Reply-To: <397715@nixpkgs.nixlore.dev>
References: <397715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397715#issuecomment-2883714750
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/7c7a1k2qp5bzv9mry4iijvbqrhd3vwnz-gnome-secrets-11.1.1.drv' failed with exit code 1;
       last 25 log lines:
       > Version: 1.7.2
       > Source dir: /build/source
       > Build dir: /build/source/build
       > Build type: native build
       > Project name: secrets
       > Project version: 11.1.1
       > Host machine cpu family: x86_64
       > Host machine cpu: x86_64
       > Message: Looking for dependencies
       > Program python3 (pykeepass, pyotp, validators, zxcvbn_rs_py, PyKCS11, yubico) found: YES (/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3) modules: pykeepass, pyotp, validators, zxcvbn_rs_py, PyKCS11, yubico
       > Message: Found python3 binary
       > Found pkg-config: YES (/nix/store/2crk9xnq5x9v7yf0r2nwkgj8qsmxr4ly-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
       > Run-time dependency glib-2.0 found: YES 2.84.1
       > Run-time dependency gio-2.0 found: YES 2.84.1
       > Run-time dependency gobject-introspection-1.0 found: YES 1.84.0
       > Run-time dependency gtk4 found: YES 4.18.5
       > Run-time dependency libadwaita-1 found: YES 1.7.2
       > Dependency pygobject-3.0 found: NO. Found 3.50.0 but need: '>= 3.52'
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency pygobject-3.0 found: NO
       >
       > meson.build:39:0: ERROR: Dependency lookup for pygobject-3.0 with method 'pkgconfig' failed: Invalid version, need 'pygobject-3.0' ['>= 3.52'] found '3.50.0'.
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run:
         nix log /nix/store/7c7a1k2qp5bzv9mry4iijvbqrhd3vwnz-gnome-secrets-11.1.1.drv

```
