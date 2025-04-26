From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Sat, 26 Apr 2025 11:21:09 +0000
Message-ID: <394870.c2832044775@nixpkgs.nixlore.dev>
In-Reply-To: <394870@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#issuecomment-2832044775
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to include a Cargo.lock patch because I ran into https://github.com/bytecodealliance/wasmtime/issues/10184 while rebasing & resolving conflicts.
