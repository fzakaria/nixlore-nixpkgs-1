From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Tue, 19 Nov 2024 07:13:22 +0000
Message-ID: <327052.c2484865454@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#issuecomment-2484865454
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about `haskellPackages.hz3`?
```
hz3> error: In file included from dist/build/Z3/Base/C_hsc_make.c:1:
hz3> C.hsc: In function ‘main’:
hz3> C.hsc:95:16: error: ‘Z3_TRUE’ undeclared (first use in this function); did you mean ‘Z3_L_TRUE’?
hz3> /nix/store/vpvh48d7m0avfzcljb89hbdc0c4zjxdy-ghc-9.6.6/lib/ghc-9.6.6/lib/template-hsc.h:45:10: note: in definition of macro ‘hsc_const’
hz3>    45 |     if ((x) < 0)                                      \
hz3>       |          ^
hz3> C.hsc:95:16: note: each undeclared identifier is reported only once for each function it appears in
hz3> /nix/store/vpvh48d7m0avfzcljb89hbdc0c4zjxdy-ghc-9.6.6/lib/ghc-9.6.6/lib/template-hsc.h:45:10: note: in definition of macro ‘hsc_const’
hz3>    45 |     if ((x) < 0)                                      \
hz3>       |          ^
hz3> C.hsc:97:16: error: ‘Z3_FALSE’ undeclared (first use in this function); did you mean ‘Z3_L_FALSE’?
hz3> /nix/store/vpvh48d7m0avfzcljb89hbdc0c4zjxdy-ghc-9.6.6/lib/ghc-9.6.6/lib/template-hsc.h:45:10: note: in definition of macro ‘hsc_const’
hz3>    45 |     if ((x) < 0)                                      \
hz3>       |          ^
hz3>
```
