From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 20.0.2 -> 21.0.0
Date: Wed, 22 May 2024 16:46:36 +0000
Message-ID: <313230.c2125287439@nixpkgs.nixlore.dev>
In-Reply-To: <313230@nixpkgs.nixlore.dev>
References: <313230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313230#issuecomment-2125287439
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is failing on ofborg:
```
cargo test -j 80 --profile release --target aarch64-unknown-linux-gnu --frozen --package wasmtime-runtime -- --test-threads=80
error: package ID specification `wasmtime-runtime` did not match any packages
```
