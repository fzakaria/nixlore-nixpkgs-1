From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtool: replace rustc-serialize version to unbreak build
Date: Wed, 15 May 2024 10:11:14 +0000
Message-ID: <311897.c2112107310@nixpkgs.nixlore.dev>
In-Reply-To: <311897@nixpkgs.nixlore.dev>
References: <311897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311897#issuecomment-2112107310
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[...]
dtool>     Finished test [unoptimized + debuginfo] target(s) in 28.90s
dtool> warning: the following packages contain code that will be rejected by a future version of Rust: serde_test v1.0.104
dtool> note: to see what the problems were, use the option `--future-incompat-report`, or run `cargo report future-incompatibilities --id 1`
dtool>      Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/debug/deps/dtool-1df14c63a48c58ba)
dtool> running 19 tests
dtool> test modules::base64::tests::test_cases ... ok
dtool> test modules::base58::tests::test_cases ... ok
dtool> test modules::case::tests::test_cases ... ok
dtool> test modules::eddsa::tests::test_cases ... ok
dtool> test modules::aes::tests::test_cases ... ok
dtool> test modules::hex::tests::test_cases ... ok
dtool> test modules::hex::tests::test_h2b ... ok
dtool> test modules::html::tests::test_cases ... ok
dtool> test modules::number_codec::tests::test_cases ... ok
dtool> test modules::number_system::tests::test_cases ... ok
dtool> test modules::pbkdf2::tests::test_cases ... ok
dtool> test modules::hash::tests::test_cases ... ok
dtool> test modules::re::tests::test_cases ... ok
dtool> test modules::sm4::tests::test_cases ... ok
dtool> test modules::time::tests::test_cases ... ok
dtool> test modules::unicode::tests::test_cases ... ok
dtool> test modules::url::tests::test_cases ... ok
dtool> test modules::srdsa::tests::test_cases ... ok
dtool> test modules::ecdsa::tests::test_cases ... ok
dtool> test result: ok. 19 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.19s
dtool> Finished cargoCheckHook
dtool> Running phase: installPhase
dtool> Executing cargoInstallHook
dtool> Finished cargoInstallHook
dtool> Running phase: fixupPhase
dtool> shrinking RPATHs of ELF executables and libraries in /nix/store/ask7z11cc9zjr4i4gn0i92p3zv0l8rm2-dtool-0.12.0
dtool> shrinking /nix/store/ask7z11cc9zjr4i4gn0i92p3zv0l8rm2-dtool-0.12.0/bin/dtool
dtool> checking for references to /build/ in /nix/store/ask7z11cc9zjr4i4gn0i92p3zv0l8rm2-dtool-0.12.0...
dtool> patching script interpreter paths in /nix/store/ask7z11cc9zjr4i4gn0i92p3zv0l8rm2-dtool-0.12.0
dtool> stripping (with command strip and flags -S -p) in  /nix/store/ask7z11cc9zjr4i4gn0i92p3zv0l8rm2-dtool-0.12.0/bin
 nix shell -L .#dtool
 dtool case
asdf
ASDF
asdf
Asdf
asdf
Asdf
asdf
ASDF
asdf
aSdF
```
