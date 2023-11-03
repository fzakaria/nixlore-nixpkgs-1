From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clash: Source code deleted
Date: Fri, 03 Nov 2023 11:42:39 +0000
Message-ID: <265200.c1792292920@nixpkgs.nixlore.dev>
In-Reply-To: <265200@nixpkgs.nixlore.dev>
References: <265200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265200#issuecomment-1792292920
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's easy to get the source code from the cache: (like in #149201)
```bash
$ nix repl '<nixpkgs>'
warning: future versions of Nix will require using `--file` to load a file
Welcome to Nix 2.13.6. Type :? for help.

Loading installable ''...
Added 19224 variables.
nix-repl> :b pkgs.clash.src

This derivation produced the following outputs:
  out -> /nix/store/ws91h2rhd191mpi6rmc8iqf4qjdsl84d-source
```
