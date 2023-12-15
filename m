From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: 0.14.0 -> 0.15.0
Date: Fri, 15 Dec 2023 22:50:05 +0000
Message-ID: <274552.c1858580798@nixpkgs.nixlore.dev>
In-Reply-To: <274552@nixpkgs.nixlore.dev>
References: <274552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274552#issuecomment-1858580798
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build seems to fail from the tests

```rust
       > test manager::tests::test_replace ... ok
       >
       > test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 6 filtered out; finished in 0.00s
       >
       >         PASS [   0.002s] clipcat-server manager::tests::test_replace
       > ------------
       >      Summary [  35.039s] 16 tests run: 15 passed (1 flaky), 1 failed, 0 skipped
       >    FLAKY 2/6 [   2.416s] clipcat-clipboard::default test_x11_primary
       >   TRY 6 FAIL [   4.521s] clipcat-clipboard::default test_x11_clipboard
       > error: test run failed
```
