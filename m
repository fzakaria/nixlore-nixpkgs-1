From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 32.0.0 -> 33.0.0
Date: Thu, 29 May 2025 11:56:56 +0000
Message-ID: <411163.c2919180206@nixpkgs.nixlore.dev>
In-Reply-To: <411163@nixpkgs.nixlore.dev>
References: <411163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411163#issuecomment-2919180206
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, so that means that the target/release/build/wasmtime-c-api-impl-*/out/include/... has the "compiled" headers?

@dev-null-undefined: yes, you can double check with `target/release/build/wasmtime-c-api-impl-*/out/include/wasmtime/conf.h`. The unprocessed tree has `conf.h.in` (https://github.com/bytecodealliance/wasmtime/blob/0fabedfece020cab90124768c3dc94b8d95ca4ab/crates/c-api/include/wasmtime/conf.h.in), whereas the finalized one has the processed `conf.h` file.
