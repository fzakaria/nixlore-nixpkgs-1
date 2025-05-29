From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 32.0.0 -> 33.0.0
Date: Thu, 29 May 2025 06:35:13 +0000
Message-ID: <411163.c2918457673@nixpkgs.nixlore.dev>
In-Reply-To: <411163@nixpkgs.nixlore.dev>
References: <411163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411163#issuecomment-2918457673
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And from my understanding, the whole build process must be done using CMake since https://github.com/bytecodealliance/wasmtime/commit/566669eed20a12e8ed552abc60c51043f7702559

This is the case as of today. It's a `nativeBuildInput` for the derivation, and it's invoked in its `build.rs` script: https://github.com/bytecodealliance/wasmtime/blob/0fabedfece020cab90124768c3dc94b8d95ca4ab/crates/c-api/build.rs
