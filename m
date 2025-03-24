From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ytermusic: return cargo.lock to git version
Date: Mon, 24 Mar 2025 22:21:36 +0000
Message-ID: <390235.c2749530237@nixpkgs.nixlore.dev>
In-Reply-To: <390235@nixpkgs.nixlore.dev>
References: <390235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390235#issuecomment-2749530237
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation still fails, but it's not your fault 🫠
```console
       > error[E0282]: type annotations needed for `Box<_>`
       >   --> /build/ytermusic-0.1.0-vendor/time-0.3.34/src/format_description/parse/mod.rs:83:9
       >    |
       > 83 |     let items = format_items
       >    |         ^^^^^
       > ...
       > 86 |     Ok(items.into())
       >    |              ---- type must be known at this point
       >    |
       >    = note: this is an inference error on crate `time` caused by an API change in Rust 1.80.0; update `time` to version `>=0.3.35` by calling `cargo update`
       ```
