From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: 1.6.0 -> 1.7.0
Date: Tue, 25 Feb 2025 13:55:21 +0000
Message-ID: <383480.c2682060007@nixpkgs.nixlore.dev>
In-Reply-To: <383480@nixpkgs.nixlore.dev>
References: <383480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383480#issuecomment-2682060007
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I'm getting a hash mismatch for the sources:

```
error: hash mismatch in fixed-output derivation '/nix/store/5f0q9wn2v2klcq2ysvlrdx4lgwvyydbv-source.drv':
         specified: sha256-b4I+RvxjCAcHam/uhvUQZrnET9QWeBlhobLeXkMcdRA=
            got:    sha256-oFhXQ0WB+WUV60vL26Z167FOI4LRAsr/nB5fxrjGrZw=
```

Maybe upstream force pushed tags?
