From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mvc-updates: jailbreak
Date: Mon, 14 Apr 2025 20:08:56 +0000
Message-ID: <398644.c2802868759@nixpkgs.nixlore.dev>
In-Reply-To: <398644@nixpkgs.nixlore.dev>
References: <398644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398644#issuecomment-2802868759
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this yesterday and now again: This doesn't build for me, but fails with:
```
[1 of 1] Compiling MVC.Updates      ( src/MVC/Updates.hs, dist/build/MVC/Updates.o, dist/build/MVC/Updates.dyn_o )

src/MVC/Updates.hs:164:21: error: [GHC-76037]
    Not in scope: ‘L.pretraverseM’
    NB: the module ‘Control.Foldl’ does not export ‘pretraverseM’.
    |
164 |             foldT = L.pretraverseM _Left foldL <*> L.pretraverseM _Right foldR
    |                     ^^^^^^^^^^^^^^

src/MVC/Updates.hs:164:52: error: [GHC-76037]
    Not in scope: ‘L.pretraverseM’
    NB: the module ‘Control.Foldl’ does not export ‘pretraverseM’.
    |
164 |             foldT = L.pretraverseM _Left foldL <*> L.pretraverseM _Right foldR
    |  
```
