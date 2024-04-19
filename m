From: "11raob" <11raob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lfortran
Date: Fri, 19 Apr 2024 22:05:34 +0000
Message-ID: <305403.c2067337470@nixpkgs.nixlore.dev>
In-Reply-To: <305403@nixpkgs.nixlore.dev>
References: <305403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305403#issuecomment-2067337470
X-GitHub-Login: 11raob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full Fortran 2018 support
The parser can now parse all of Fortran 2018 syntax to AST. A smaller subset can be transformed into ASR and even smaller subset compiled via LLVM to machine code. We are now working on extending the subset that LFortran can fully compile until we reach full Fortran 2018 support.
