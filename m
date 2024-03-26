From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2patool: init at 0.8.2
Date: Tue, 26 Mar 2024 13:25:58 +0000
Message-ID: <292020.c2020426682@nixpkgs.nixlore.dev>
In-Reply-To: <292020@nixpkgs.nixlore.dev>
References: <292020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292020#issuecomment-2020426682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux build is failing:

```
running 5 tests
test signer::tests::test_sign_config ... ok
test signer::tests::test_sign_from ... ok
test signer::tests::test_sign_default ... ok
test info::tests::test_manifest_config ... ok
test tests::test_manifest_config ... FAILED
failures:
---- tests::test_manifest_config stdout ----
thread 'tests::test_manifest_config' panicked at src/main.rs:389:14:
embed: CoseTimeStampGeneration
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
failures:
    tests::test_manifest_config
test result: FAILED. 4 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s
error: test failed, to rerun pass `--bin c2patool`
error: builder for '/nix/store/zjrrkh32q4rwc5f7sc1h0a0zqwhj5rbk-c2patool-0.7.0.drv' failed with exit code 101;
```
