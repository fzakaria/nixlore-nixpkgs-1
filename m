From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: blas (pkgsStatic)
Date: Thu, 27 Feb 2025 21:34:28 +0000
Message-ID: <372554.c2689161364@nixpkgs.nixlore.dev>
In-Reply-To: <372554@nixpkgs.nixlore.dev>
References: <372554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372554#issuecomment-2689161364
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work:

```
% nix-build -A pkgsStatic.blas
/nix/store/aq8724faar2gsjn689s2zhz5l1lalp1x-blas-static-x86_64-unknown-linux-musl-3
```
