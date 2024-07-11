From: "cowlingjosh" <cowlingjosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_turbo_1.13.2_=E2=86=92_2.0.6?=
Date: Thu, 11 Jul 2024 08:14:52 +0000
Message-ID: <326146.c2222312697@nixpkgs.nixlore.dev>
In-Reply-To: <326146@nixpkgs.nixlore.dev>
References: <326146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326146#issuecomment-2222312697
X-GitHub-Login: cowlingjosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried to update to 2.06 directly following the previous implementation, https://github.com/cowlingjosh/nixpkgs/tree/jcowling/turbo/pkgs/tools/misc/turbo, but with both`RUST_BOOTSTRAP=0` and `RUST_BOOSTRAP=1` I got compiler errors (due to use of [LazyLock](https://doc.rust-lang.org/std/sync/struct.LazyLock.html) and `#![feature(X)]` flags)  during build time (on aarch64-darwin).
