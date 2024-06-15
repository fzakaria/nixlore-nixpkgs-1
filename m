From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 15 Jun 2024 11:46:10 +0000
Message-ID: <303849.c2169384739@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2169384739
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebased and cherry-picked #314845. This makes `./outpaths.nix` evaluate locally for me.

I fixed the underlying problem (treated a "mostly-attrset-but-potentially-string" as an attrset unconditionally) and dropped this commit. `./outpaths.nix` still evaluates fine.

---

Imho, this is now in very good shape and deserves some reviews.
