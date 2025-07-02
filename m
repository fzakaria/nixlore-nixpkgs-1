From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: fix (system) libffi header discovery
Date: Wed, 02 Jul 2025 13:26:22 +0000
Message-ID: <421477.r2979170190@nixpkgs.nixlore.dev>
In-Reply-To: <421477@nixpkgs.nixlore.dev>
References: <421477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421477#pullrequestreview-2979170190
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM.

Did some more testing and all good, so far. x86_64-darwin build still pending, but I don't expect any surprises. Edit: Ah, I see you did that already by now. Will skip that.

There was one surprise, though: This is the first time, I think, that I was able to build `pkgsStatic.haskell.packages.ghc94.hello` successfully on darwin. Did pkgsStatic ever work on darwin before? I might be mistaken, but I think the last few times I tried it didn't work.

Now, whether that's because of this PR or not is a different question, but this is **massive**!

(I was not able to build `th-orphans` as a random TH package, yet, but that was gmp-related, so I am currently trying with `native-bignum`)

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
