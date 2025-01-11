From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpdocumentor: switch to buildComposerProject2
Date: Sat, 11 Jan 2025 15:31:52 +0000
Message-ID: <372759.c2585303967@nixpkgs.nixlore.dev>
In-Reply-To: <372759@nixpkgs.nixlore.dev>
References: <372759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372759#issuecomment-2585303967
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this during nixpkgs-review:

```
error: hash mismatch in fixed-output derivation '/nix/store/d1gckkgn4b5a1vip6jfh9s1iindjgk0r-phpdocumentor-composer-repository-3.6.0.drv':
        likely URL: (unknown)
         specified: sha256-d+K/4xdhk0OlGmcjIRbMmTJJZjDSqfkvmynOl2thtmg=
            got:    sha256-+tkBDPfxnGmlHbgl6GN0Bxsh40Fawi948+O041wGXwc=
```
