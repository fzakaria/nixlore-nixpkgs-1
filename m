From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server: copilot-language-server fails to lauch
Date: Fri, 21 Mar 2025 10:04:21 +0000
Message-ID: <391730.c2742894469@nixpkgs.nixlore.dev>
In-Reply-To: <391730@nixpkgs.nixlore.dev>
References: <391730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391730#issuecomment-2742894469
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix run github:arunoruto/flake#copilot-language-server -L -- --version
do you want to allow configuration setting 'extra-substituters' to be set to 'https://nix-community.cachix.org https://colmena.cachix.org' (y/N)? n
do you want to permanently mark this value as untrusted (y/N)? n
warning: ignoring untrusted flake configuration setting 'extra-substituters'.
Pass '--accept-flake-config' to trust it
do you want to allow configuration setting 'extra-trusted-public-keys' to be set to 'nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs= colmena.cachix.org-1:7BzpDnjjH8ki2CT3f6GdOk7QAzPOl+1t3LvTLXqYcSg=' (y/N)? n
do you want to permanently mark this value as untrusted (y/N)? n
warning: ignoring untrusted flake configuration setting 'extra-trusted-public-keys'.
Pass '--accept-flake-config' to trust it
copilot-language-server> Running phase: unpackPhase
copilot-language-server> unpacking source archive /nix/store/q95b49ky0wziz6jcnhk213dsva62ap8c-source
copilot-language-server> source root is source
copilot-language-server> Running phase: patchPhase
copilot-language-server> Running phase: updateAutotoolsGnuConfigScriptsPhase
copilot-language-server> Running phase: configurePhase
copilot-language-server> no configure script, doing nothing
copilot-language-server> Running phase: buildPhase
copilot-language-server> no Makefile or custom buildPhase, doing nothing
copilot-language-server> Running phase: installPhase
copilot-language-server> Running phase: fixupPhase
copilot-language-server> shrinking RPATHs of ELF executables and libraries in /nix/store/215zcf9b49m95qqd5zsyzkwhhdnxfnsn-copilot-language-server-1.280.0
copilot-language-server> shrinking /nix/store/215zcf9b49m95qqd5zsyzkwhhdnxfnsn-copilot-language-server-1.280.0/bin/copilot-language-server
copilot-language-server> checking for references to /build/ in /nix/store/215zcf9b49m95qqd5zsyzkwhhdnxfnsn-copilot-language-server-1.280.0...
copilot-language-server> patching script interpreter paths in /nix/store/215zcf9b49m95qqd5zsyzkwhhdnxfnsn-copilot-language-server-1.280.0
Could not start dynamically linked executable: /nix/store/215zcf9b49m95qqd5zsyzkwhhdnxfnsn-copilot-language-server-1.280.0/bin/copilot-language-server
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
