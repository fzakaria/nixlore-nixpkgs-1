From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php84Packages.composer: 2.8.1 -> 2.8.4
Date: Fri, 10 Jan 2025 19:19:13 +0000
Message-ID: <372696.c2583700237@nixpkgs.nixlore.dev>
In-Reply-To: <372696@nixpkgs.nixlore.dev>
References: <372696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372696#issuecomment-2583700237
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the hash issue for php81Packages.psysh, php82Packages.psysh, php83Packages.psysh, php84Packages.psysh

```
checking for references to /build/ in /nix/store/vkvh16i2657w49a4farfp7dws27rwdc4-psysh-composer-repository-0.12.7...
error: hash mismatch in fixed-output derivation '/nix/store/9gb0vf8y2y260f4bghxkvzxdsb8ds9gk-psysh-composer-repository-0.12.7.drv':
         specified: sha256-i9x/4dJ798iwMciUdO6KdCkna3SrH+L1bKEpen4Ol00=
            got:    sha256-ODUfR7PsM1YKkEIl4KEAHcY2irqlqMGlpvmEYV1M2jk=
error: 1 dependencies of derivation '/nix/store/b6q8yp7wmyvi6ql9x9dvmw0hjm7896qd-psysh-0.12.7.drv' failed to build

shrinking RPATHs of ELF executables and libraries in /nix/store/vkvh16i2657w49a4farfp7dws27rwdc4-psysh-composer-repository-0.12.7
checking for references to /build/ in /nix/store/vkvh16i2657w49a4farfp7dws27rwdc4-psysh-composer-repository-0.12.7...
error: hash mismatch in fixed-output derivation '/nix/store/yqg2kr66jmranwnrqcca7c0msjx3qmx8-psysh-composer-repository-0.12.7.drv':
         specified: sha256-i9x/4dJ798iwMciUdO6KdCkna3SrH+L1bKEpen4Ol00=
            got:    sha256-ODUfR7PsM1YKkEIl4KEAHcY2irqlqMGlpvmEYV1M2jk=
error: 1 dependencies of derivation '/nix/store/hxlh9906z9ligs8jsi0hb7kdw81i8a2x-psysh-0.12.7.drv' failed to build

```
