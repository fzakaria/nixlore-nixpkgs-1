From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tree-sitter v0.25.3 (with `webUISupport` enabled)
Date: Fri, 23 May 2025 00:37:53 +0000
Message-ID: <409511.c2902951577@nixpkgs.nixlore.dev>
In-Reply-To: <409511@nixpkgs.nixlore.dev>
References: <409511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409511#issuecomment-2902951577
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems that the `EM_CACHE` environment variable isn't applying?

https://github.com/emscripten-core/emscripten/blob/ad45783681d2d6d665cc6f05abaf4ce44a378e2a/docs/emcc.txt#L471-L473
