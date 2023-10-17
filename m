From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-llvm-cov: 0.5.33 -> 0.5.35
Date: Tue, 17 Oct 2023 21:21:41 +0000
Message-ID: <261650.c1767207759@nixpkgs.nixlore.dev>
In-Reply-To: <261650@nixpkgs.nixlore.dev>
References: <261650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261650#issuecomment-1767207759
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 261650` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cargo-llvm-cov

1 test failed:
<pre>failures:

---- bin_crate stdout ----
thread 'bin_crate' panicked at 'called `Result::unwrap()` on an `Err` value: bin_crate/bin_crate

Caused by:
    0: could not execute process `cd "/build/source/tests/fixtures/crates/bin_crate" && "git" "ls-files"`
    1: No such file or directory (os error 2)', tests/test.rs:38:14
