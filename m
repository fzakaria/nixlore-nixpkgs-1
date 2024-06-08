From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: addressing a series of issues encountered while using Rust's self-contained `ld.lld`
Date: Sat, 08 Jun 2024 11:50:39 +0000
Message-ID: <314268.c2156003422@nixpkgs.nixlore.dev>
In-Reply-To: <314268@nixpkgs.nixlore.dev>
References: <314268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314268#issuecomment-2156003422
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I now actually doubt, this ever worked because we are trying to use the 64-bit link-loader for a 32-bit executable.
> 
> I can use `rustup` of the master branch or the PR to build `pkgsi686Linux.rustup` on x86-64, and then use `rustup` to install `rustc` for `x86-64` to reproduce a similar issue.

If you can fix it, it's nice, but it would be also not a new regression because it's broken just now.
