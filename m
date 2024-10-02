From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: edgedb
Date: Wed, 02 Oct 2024 00:47:09 +0000
Message-ID: <345806.c2387361866@nixpkgs.nixlore.dev>
In-Reply-To: <345806@nixpkgs.nixlore.dev>
References: <345806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345806#issuecomment-2387361866
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, i get same derivation hash, so something must be different about your system itself

```
edgedb 
«derivation /nix/store/5b2z7d8x5iyzcv5kx5sdq8cq7qr7ymrs-edgedb-5.3.0.drv»
```

also this is where panic comes from https://github.com/rust-secure-code/cargo-auditable/blob/master/cargo-auditable/src/rustc_wrapper.rs#L101

somehow it's failing to run rust.

I'll try building locally few times, maybe it can be reproduced, also we should check next build run on hydra
