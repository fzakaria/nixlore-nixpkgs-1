From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ripasso-cursive: cosmetic changes
Date: Wed, 04 Dec 2024 12:15:17 +0000
Message-ID: <361736.c2517185615@nixpkgs.nixlore.dev>
In-Reply-To: <361736@nixpkgs.nixlore.dev>
References: <361736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361736#issuecomment-2517185615
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I keep having a test failure on the darwin community builder:
```
failures:

---- pass::pass_tests::test_add_recipient_not_in_key_ring stdout ----
thread 'reqwest-internal-sync-runtime' panicked at /private/tmp/nix-build-ripasso-cursive-0.7.0.drv-1/ripasso-cursive-0.7.0-vendor.tar.gz/system-configuration/src/dynamic_store.rs:1>
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
thread 'pass::pass_tests::test_add_recipient_not_in_key_ring' panicked at /private/tmp/nix-build-ripasso-cursive-0.7.0.drv-1/ripasso-cursive-0.7.0-vendor.tar.gz/reqwest/src/blocking>
event loop thread panicked


failures:
    pass::pass_tests::test_add_recipient_not_in_key_ring

test result: FAILED. 125 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.12s
```
