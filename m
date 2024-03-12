From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojan-rs: init at 0.16.0-unstable-2024-11-21
Date: Tue, 12 Mar 2024 06:59:22 +0000
Message-ID: <295234.c1990908548@nixpkgs.nixlore.dev>
In-Reply-To: <295234@nixpkgs.nixlore.dev>
References: <295234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295234#issuecomment-1990908548
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compile errors may cauzed by the rustc version.
```
   Compiling lock_api v0.4.9
   Compiling memoffset v0.7.1
   Compiling crossbeam-epoch v0.9.13
error[E0635]: unknown feature `proc_macro_span_shrink`
  --> /build/trojan-rs-0.16.0-vendor.tar.gz/proc-macro2/src/lib.rs:92:30
   |
92 |     feature(proc_macro_span, proc_macro_span_shrink)
   |                              ^^^^^^^^^^^^^^^^^^^^^^

   Compiling tinyvec_macros v0.1.0
   Compiling parking_lot_core v0.9.5
```
