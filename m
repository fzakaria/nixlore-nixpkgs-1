From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara-x: 0.15.0 -> 1.4.0, python313Packages.yara-x: 0.15.0 -> 1.4.0
Date: Wed, 02 Jul 2025 15:50:05 +0000
Message-ID: <421827.c3028377386@nixpkgs.nixlore.dev>
In-Reply-To: <421827@nixpkgs.nixlore.dev>
References: <421827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421827#issuecomment-3028377386
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build at the moment with the following:
```
Error: CliError { error: Some(failed to get `aho-corasick` as a dependency of package `yara-x v1.3.0 (/build/source/lib)`

Caused by:
    0: failed to load source for dependency `aho-corasick`
    1: Unable to update registry `crates-io`
    2: failed to update replaced source registry `crates-io`
    3: failed to parse manifest at `/build/yara-x-1.3.0-vendor/cranelift-assembler-x64-meta-0.121.0/Cargo.toml`
    4: feature `edition2024` is required
       
       The package requires the Cargo feature called `edition2024`, but that feature is not stabilized in this version of Cargo (1.79.0).
       Consider trying a more recent nightly release.
       See https://doc.rust-lang.org/nightly/cargo/reference/unstable.html#edition-2024 for more information about the status of this feature.
       ), exit_code: 101 }
```
