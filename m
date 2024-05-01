From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-conduit: 0.6.0 -> 0.7.0
Date: Wed, 01 May 2024 05:31:29 +0000
Message-ID: <306801.c2088002617@nixpkgs.nixlore.dev>
In-Reply-To: <306801@nixpkgs.nixlore.dev>
References: <306801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306801#issuecomment-2088002617
X-GitHub-Login: tamara-schmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this compile error when building your branch locally:

```
   Compiling rust-rocksdb v0.24.0
error[E0425]: cannot find function `rocksdb_wait_for_compact` in crate `ffi`
    --> /build/cargo-vendor-dir/rust-rocksdb-0.24.0/src/db.rs:1759:27
```

Is this just me?
