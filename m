From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk: 1.3.0 -> 1.3.1
Date: Sun, 20 Oct 2024 18:11:02 +0000
Message-ID: <349891.c2425162889@nixpkgs.nixlore.dev>
In-Reply-To: <349891@nixpkgs.nixlore.dev>
References: <349891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349891#issuecomment-2425162889
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86 darwin
```bash
 warning: `hbb_common` (lib) generated 3 warnings (1 duplicate)
┃        >    Compiling rustdesk v1.3.1 (/private/tmp/nix-build-rustdesk-1.3.1.drv-0/source)
┃        > error: failed to run custom build command for `magnum-opus v0.4.0 (https://github.com/rustdesk-org/magnum-opus#5cd2bf98)`
┃        >
┃        > Caused by:
┃        >   process didn't exit successfully: `/private/tmp/nix-build-rustdesk-1.3.1.drv-0/source/target/release/build/magnum-opus-baa076edece87af7/build-script-build` (exit status: 101)
┃        >   --- stderr
┃        >   thread 'main' panicked at /private/tmp/nix-build-rustdesk-1.3.1.drv-0/cargo-vendor-dir/magnum-opus-0.4.0/build.rs:64:9:
┃        >   Couldn't find VCPKG_ROOT, also can't fallback to homebrew because it's only for macos aarch64.
┃        >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
