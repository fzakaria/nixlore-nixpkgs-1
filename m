From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc983.haskell-language-server: unbreak
Date: Sat, 09 Nov 2024 18:02:05 +0000
Message-ID: <354305.c2466346124@nixpkgs.nixlore.dev>
In-Reply-To: <354305@nixpkgs.nixlore.dev>
References: <354305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354305#issuecomment-2466346124
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing the patch :+1:

I ran the following to test locally:

```bash
cd nixpkgs
nix build .#haskell.packages.ghc98.haskell-language-server
```

after a long while it produced a working binary. That got me to think that this patch works.

How did you test this patch / what commands do you typically run to test a PR like this? This way I'll try to test it more carefully next time.

(Now from reading over it, I guess `ghc98` is not ghc 9.8.3 but ghc 9.8.2. But then the patch should still have failed, right?)
