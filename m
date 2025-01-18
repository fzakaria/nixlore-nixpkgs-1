From: "marcusnewton" <marcusnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-expand: 1.0.96 -> 1.0.100
Date: Sat, 18 Jan 2025 01:07:33 +0000
Message-ID: <373813.c2599441176@nixpkgs.nixlore.dev>
In-Reply-To: <373813@nixpkgs.nixlore.dev>
References: <373813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373813#issuecomment-2599441176
X-GitHub-Login: marcusnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version seems to have introduced an issue on `aarch64-apple-darwin`

```
error: failed to run custom build command for `bat v0.25.0`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-cargo-expand-1.0.100.drv-0/source/target/release/build/bat-bbe0420deb331cc3/build-script-main` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build/
  cargo:rerun-if-changed=src/syntax_mapping/builtins/

  --- stderr
  Error: IO error for operation on src/syntax_mapping/builtins/macos: No such file or directory (os error 2)

  Caused by:
      No such file or directory (os error 2)
 ```
