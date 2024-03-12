From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojan-rs: init at 0.16.0-unstable-2024-11-21
Date: Tue, 12 Mar 2024 09:32:57 +0000
Message-ID: <295234.c1991164309@nixpkgs.nixlore.dev>
In-Reply-To: <295234@nixpkgs.nixlore.dev>
References: <295234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295234#issuecomment-1991164309
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this has been fixed in master.

Nope.

```
trojan-rs>    Compiling tracing v0.1.37
trojan-rs>    Compiling clap v4.0.32
trojan-rs> error[E0554]: `#![feature]` may not be used on the stable release channel
trojan-rs>   --> /build/trojan-rs-0.16.0-vendor.tar.gz/ipset/src/lib.rs:70:1
trojan-rs>    |
trojan-rs> 70 | #![feature(c_variadic)]
trojan-rs>    | ^^^^^^^^^^^^^^^^^^^^^^^
trojan-rs> 
trojan-rs> error[E0554]: `#![feature]` may not be used on the stable release channel
trojan-rs>   --> /build/trojan-rs-0.16.0-vendor.tar.gz/ipset/src/lib.rs:71:1
trojan-rs>    |
trojan-rs> 71 | #![feature(concat_idents)]
trojan-rs>    | ^^^^^^^^^^^^^^^^^^^^^^^^^^
trojan-rs> 
trojan-rs> error[E0554]: `#![feature]` may not be used on the stable release channel
trojan-rs>   --> /build/trojan-rs-0.16.0-vendor.tar.gz/ipset/src/lib.rs:71:12
trojan-rs>    |
trojan-rs> 71 | #![feature(concat_idents)]
trojan-rs>    |            ^^^^^^^^^^^^^
trojan-rs> 
trojan-rs> For more information about this error, try `rustc --explain E0554`.
trojan-rs> error: could not compile `ipset` (lib) due to 3 previous errors
trojan-rs> warning: build failed, waiting for other jobs to finish...
```
