From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_jujutsu:_0.21.0_=E2=86=92_0.22.0?=
Date: Wed, 02 Oct 2024 19:08:10 +0000
Message-ID: <345985.c2389486750@nixpkgs.nixlore.dev>
In-Reply-To: <345985@nixpkgs.nixlore.dev>
References: <345985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345985#issuecomment-2389486750
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--------- Report for 'x86_64-linux' ---------
1 package failed to build:
lazyjj

1 package built:
jujutsu
```
⚠ lazyjj-0.3.1 failed with exit code 101 after ⏱ 19s in checkPhase
```
━ 1 Errors:
┃ error: builder for '/nix/store/6pdm9y43m93ha4ha465qhgsk5d4p79d3-lazyjj-0.3.1.drv' failed with exit code 101;
┃        last 25 log lines:
┃        > Snapshot file: src/commander/snapshots/lazyjj__commander__branches__tests__get_branch_show.snap
┃        > Snapshot: get_branch_show
┃        > Source: src/commander/branches.rs:227
┃        > ────────────────────────────────────────────────────────────────────────────────
┃        > Expression: branch_show
┃        > ────────────────────────────────────────────────────────────────────────────────
┃        > -old snapshot
┃        > +new results
┃        > ────────────┬───────────────────────────────────────────────────────────────────
┃        >     0       │-"Commit ID: [COMMIT_ID]\nChange ID: [Change ID]\nBranches: test test@git\nAuthor: lazyjj <lazyjj@example.com> (([DATE_TIME]))\nCommitter: lazyjj <lazyjj@example.com> (([DATE_TIME]))\n\n    (no description set)\n"
┃        >           0 │+"Commit ID: [COMMIT_ID]\nChange ID: [Change ID]\nBookmarks: test test@git\nAuthor: lazyjj <lazyjj@example.com> (([DATE_TIME]))\nCommitter: lazyjj <lazyjj@example.com> (([DATE_TIME]))\n\n    (no description set)\n"
┃        > ────────────┴───────────────────────────────────────────────────────────────────
┃        > To update snapshots run `cargo insta review`
┃        > Stopped on the first failure. Run `cargo insta test` to run all snapshots.
┃        > thread 'commander::branches::tests::get_branch_show' panicked at /build/lazyjj-0.3.1-vendor.tar.gz/insta/src/runtime.rs:562:9:
┃        > snapshot assertion for 'get_branch_show' failed in line 227
┃        > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
┃        >
┃        >
┃        > failures:
┃        >     commander::branches::tests::get_branch_show
┃        >
┃        > test result: FAILED. 22 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.14s
┃        >
┃        > error: test failed, to rerun pass `--bin lazyjj`
┃        For full logs, run 'nix log /nix/store/6pdm9y43m93ha4ha465qhgsk5d4p79d3-lazyjj-0.3.1.drv'.
```
