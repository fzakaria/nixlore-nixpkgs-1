From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 0.14.1 -> 0.16.0
Date: Tue, 13 May 2025 07:43:54 +0000
Message-ID: <401524.c2875402455@nixpkgs.nixlore.dev>
In-Reply-To: <401524@nixpkgs.nixlore.dev>
References: <401524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401524#issuecomment-2875402455
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport likely won't happen:
```
       > Running phase: buildPhase
       > error: failed to load manifest for workspace member `/build/source/crates/axum-utils`
       > referenced by workspace at `/build/source/Cargo.toml`
       >
       > Caused by:
       >   failed to parse manifest at `/build/source/crates/axum-utils/Cargo.toml`
       >
       > Caused by:
       >   feature `edition2024` is required
       >
       >   The package requires the Cargo feature called `edition2024`, but that feature is not stabilized in this version of Cargo (1.82.0 (8f40fc59f 2024-08-21)).
       >   Consider adding `cargo-features = ["edition2024"]` to the top of Cargo.toml (above the [package] table) to tell Cargo you are opting in to use this unstable feature.
       >   See https://doc.rust-lang.org/nightly/cargo/reference/unstable.html#edition-2024 for more information about the status of this feature.
```
