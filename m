From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 28 Feb 2024 09:40:30 +0000
Message-ID: <288644.c1968590008@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-1968590008
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this now gets me:
> 
> ```
>        ...failed with exit code 101;
>        last 10 log lines:
>        >    Compiling zluda v0.0.0 (/build/source/zluda)
>        > error: failed to run custom build command for `zluda v0.0.0 (/build/source/zluda)`
>        >
>        > Caused by:
>        >   process didn't exit successfully: `/build/source/target/release/build/zluda-80c9fbe76904c49f/build-script-build` (exit status: 101)
>        >   --- stderr
>        >   thread 'main' panicked at zluda/build.rs:4:29:
>        >   called `Result::unwrap()` on an `Err` value: could not find repository from '/build/source/zluda'; class=Repository (6); code=NotFound (-3)
>        >   note: run with `RUST_RACETRACK=1` environment variable to display a backtrace
>        > warning: build failed, waiting for other jobs to finish...
>        For full logs, run 'nix log /nix/store/rwjpny287hyrfbzx9i8jv2shil7c6xm0-zluda-3.drv'.
> error: 1 dependencies of derivation '/nix/store/klsik0x8zl188p296anp9lxya11zsknx-review-shell.drv' failed to build
> ```

Thanks for verifying that it's at least not just me. This seems to match what I'm getting with the current branch https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-1959355645 (The comment after that was just local testing while trying to bypass this error)

Any ideas?
