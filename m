From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ytermusic: fix build
Date: Sun, 16 Feb 2025 06:31:26 +0000
Message-ID: <379621.c2661277886@nixpkgs.nixlore.dev>
In-Reply-To: <379621@nixpkgs.nixlore.dev>
References: <379621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379621#issuecomment-2661277886
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is the latest release tag available. It builds on my system, but that may be because it's cached. I tried updating the package to master for you, but it gives this error that I cannot resolve.

```
error: failed to run custom build command for `rookie v0.5.6`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/rookie-fa4b38b172473266/build-script-build` (exit status: 101)
  --- stderr
  thread 'main' panicked at /build/cargo-vendor-dir/rookie-0.5.6/build.rs:5:6:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```
