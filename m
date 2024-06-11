From: "dianqk" <dianqk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: addressing a series of issues encountered while using Rust's self-contained `ld.lld`
Date: Tue, 11 Jun 2024 23:59:40 +0000
Message-ID: <314268.c2161806654@nixpkgs.nixlore.dev>
In-Reply-To: <314268@nixpkgs.nixlore.dev>
References: <314268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314268#issuecomment-2161806654
X-GitHub-Login: dianqk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 @NickCao 
Could you help me add a backport label? ~~`rustc` will switch the default linker to lld in the next stable version.~~ `rustc` has switched the default linker to lld in the nightly channel.
We can continue to improve the garbage collection issue in `rustup`.
