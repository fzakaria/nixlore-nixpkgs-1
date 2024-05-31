From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: Fix for justStaticExecutables
Date: Fri, 31 May 2024 08:10:33 +0000
Message-ID: <315464.c2141445731@nixpkgs.nixlore.dev>
In-Reply-To: <315464@nixpkgs.nixlore.dev>
References: <315464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315464#issuecomment-2141445731
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should move these overrides into the `aarch64` section of `configuration-darwin.nix` since it is the only platform affected at the moment. This would also prevent silently breaking packages if they gain a removed reference in the future.
