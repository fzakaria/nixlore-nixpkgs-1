From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: addAttrsToDerivation seems broken
Date: Mon, 17 Mar 2025 13:18:19 +0000
Message-ID: <306953.c2729478216@nixpkgs.nixlore.dev>
In-Reply-To: <306953@nixpkgs.nixlore.dev>
References: <306953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306953#issuecomment-2729478216
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge I didn't have the chance to test that yet, but the bigger point is that the example I gave above is taken from the docs (https://github.com/NixOS/nixpkgs/blob/33017e08f9418c6fa1f28413bb2f038e41513743/pkgs/stdenv/adapters.nix#L299-L304) and it doesn't work. The same applies to all the other adapters like `useMoldLinker ` or `impureUseNativeOptimizations`, it's all broken.
