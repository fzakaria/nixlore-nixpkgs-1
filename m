From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Thu, 21 Aug 2025 17:40:21 +0000
Message-ID: <394870.c3211529893@nixpkgs.nixlore.dev>
In-Reply-To: <394870@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#issuecomment-3211529893
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now sadly expecting stuff to break as soon as wasmtime 36.0.0 is merged[^1], so figuring out if we should keep an additional pinned wasmtime@29.0.1 that follows neovim/tree-sitter CMakeLists comes first, I guess. When I discussed this on Matrix before, it was suggested to lock wasmtime to whatever neovim uses, but I feel that would hold users of the CLI back quite a bit.

Maybe I should flag the PR as WIP since there isn't really a reason to build neovim with wasmtime support as of now.

[^1]: https://github.com/NixOS/nixpkgs/pull/435381#issuecomment-3211129163
