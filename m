From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pyuv
Date: Tue, 20 Aug 2024 02:03:20 +0000
Message-ID: <331474.c2297824601@nixpkgs.nixlore.dev>
In-Reply-To: <331474@nixpkgs.nixlore.dev>
References: <331474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331474#issuecomment-2297824601
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues seems persistent 

```sh
 darwin-rebuild switch --flake ~/src/system-config/.# --show-trace
warning: Git tree '/Users/mudrii/src/system-config' is dirty
building the system configuration...
warning: Git tree '/Users/mudrii/src/system-config' is dirty
error: builder for '/nix/store/zjjmcjb21dj7mdlrvv5qxvyzqkwhad0g-python3.12-pynput-1.7.6.drv' failed with exit code 1;
       last 10 log lines:
       > removing build/bdist.macosx-11.0-arm64/wheel
       > Successfully built pynput-1.7.6-py2.py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > install: skipping file '/dev/fd/63', as it was replaced while being copied
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for pynput-1.7.6-py2.py3-none-any.whl
       >   - pyobjc-framework-applicationservices not installed
       >   - pyobjc-framework-quartz not installed
       For full logs, run 'nix log /nix/store/zjjmcjb21dj7mdlrvv5qxvyzqkwhad0g-python3.12-pynput-1.7.6.drv'.
error: 1 dependencies of derivation '/nix/store/vnlx47bm6pg3s4s0zlpd36y5wif0pxhf-python3-3.12.4-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1ksfh6d0bvkx6g94bnlchal8h9sgrc2d-home-manager-applications.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-pulumi-3.122.0.drv-9/pulumi/pkg/vendor/github.com': Directory not empty
error: 1 dependencies of derivation '/nix/store/b9337925bqzpck7v5yc9s5075jn432yf-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c82bmp061c2jb08rd8k6ky0j9g4kw7m3-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lgydnryr15m68p0jr0ln53kfdvihdd3j-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2slh5dksyjl7020h8xrsw27naa4dv75w-python3-3.12.4-env-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4yh82cfgpjv931qdrw1nhsb3ngzjvswr-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x13024v0s6py3zhvi886lh3fyjzjflbh-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h9h41c39sffr86dxa7a0ha398v4ii0pa-activation-mudrii.drv' failed to build
error: 1 dependencies of derivation '/nix/store/daa6lslav4kmy6bs0s2h8lmj33hrfc1i-darwin-system-24.11.20240818.9aa35ef+darwin4.076b9a9.drv' failed to build
```
