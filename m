From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blightmud: darwin support
Date: Sat, 22 Jun 2024 23:24:20 +0000
Message-ID: <321727.c2184246619@nixpkgs.nixlore.dev>
In-Reply-To: <321727@nixpkgs.nixlore.dev>
References: <321727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321727#issuecomment-2184246619
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error log from `nixpkgs-review`:

```console
failures:

---- net::tls::test_tls::test_tls_init_verify_err stdout ----
thread 'net::tls::test_tls::test_tls_init_verify_err' panicked at src/net/tls.rs:186:48:
cannot listen on port: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- net::tls::test_tls::test_tls_init_no_verify stdout ----
thread 'net::tls::test_tls::test_tls_init_no_verify' panicked at src/net/tls.rs:186:48:
cannot listen on port: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- net::tls::test_tls::test_tls_init_verify stdout ----
thread 'net::tls::test_tls::test_tls_init_verify' panicked at src/net/tls.rs:186:48:
cannot listen on port: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }


failures:
    net::tls::test_tls::test_tls_init_no_verify
    net::tls::test_tls::test_tls_init_verify
    net::tls::test_tls::test_tls_init_verify_err

test result: FAILED. 167 passed; 3 failed; 0 ignored; 0 measured; 10 filtered out; finished in 0.59s

error: test failed, to rerun pass `--lib`
```
