From: "laycookie" <laycookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Pep9
Date: Sat, 12 Oct 2024 06:38:30 +0000
Message-ID: <342225.c2408420348@nixpkgs.nixlore.dev>
In-Reply-To: <342225@nixpkgs.nixlore.dev>
References: <342225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342225#issuecomment-2408420348
X-GitHub-Login: laycookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build using this as my `shell.nix` file
```nix
let
	pkgs = import <nixpkgs> {};
in
pkgs.mkShell {
    buildInputs = [
		pkgs.qt5.full
		pkgs.qtcreator
    ];

}
```
After which I had to run `qmake BUILD-ALL.pro` followed by `make`
Pep9 executable was located in `pep9asm` dir. as a `Pep9` file.
