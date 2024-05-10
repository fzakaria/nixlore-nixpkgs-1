From: "bugeats" <bugeats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningcss: 1.24.0 -> 1.24.1
Date: Fri, 10 May 2024 19:37:10 +0000
Message-ID: <302174.c2105167868@nixpkgs.nixlore.dev>
In-Reply-To: <302174@nixpkgs.nixlore.dev>
References: <302174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302174#issuecomment-2105167868
X-GitHub-Login: bugeats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to cross-compile for aarch64:

```
Executing cargoCheckHook
++ cargo test -j 24 --profile release --features=cli --target aarch64-unknown-linux-gnu --frozen --lib -- --test-threads=24
...
error: linker `aarch64-linux-gnu-gcc` not found
```
