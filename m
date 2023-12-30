From: "MarcCoquand" <MarcCoquand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libargon2 does not properly update LD_LIBRARY_PATH (Fatal error: exception Dl.DL_error("libargon2.so.1: cannot open shared object file: No such file or directory"))
Date: Sat, 30 Dec 2023 17:48:39 +0000
Message-ID: <277559.c1872573124@nixpkgs.nixlore.dev>
In-Reply-To: <277559@nixpkgs.nixlore.dev>
References: <277559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277559#issuecomment-1872573124
X-GitHub-Login: MarcCoquand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I created a minimal repo here that reproduces the error with direnv.

https://git.sr.ht/~marcc/minimalerror (The link to clone, you can see the source code under tree)


If you install everything then run 

```
dune build 
dune exec -- _build/default/bin/main.exe
```
Then you will get the error I posted above. It includes the nix flake and everything.
