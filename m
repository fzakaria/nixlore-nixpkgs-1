From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: 0.8.1 -> 0.8.2
Date: Mon, 23 Dec 2024 23:46:57 +0000
Message-ID: <367768.c2560439114@nixpkgs.nixlore.dev>
In-Reply-To: <367768@nixpkgs.nixlore.dev>
References: <367768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367768#issuecomment-2560439114
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: failed to run custom build command for `blink-cmp-fuzzy v0.1.0 (/private/tmp/nix-build-blink-fuzzy-lib-0.8.2.drv-0/source)`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-blink-fuzzy-lib-0.8.2.drv-0/source/target/release/build/blink-cmp-fuzzy-dc29bcba3981c8c5/build-script-build` (exit status: 101)
  --- stderr
  thread 'main' panicked at build.rs:9:10:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```
