From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] bundler: 2.5.22 -> 2.6.2
Date: Sat, 15 Feb 2025 01:02:11 +0000
Message-ID: <377415.r2619189981@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415#pullrequestreview-2619189981
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't build

       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/hba672kq269jwsfrbliq5ckj6jd2w3qs-bundler-2.6.2
       > checking for references to /build/ in /nix/store/hba672kq269jwsfrbliq5ckj6jd2w3qs-bundler-2.6.2...
       > gzipping man pages under /nix/store/hba672kq269jwsfrbliq5ckj6jd2w3qs-bundler-2.6.2/share/man/
       > stripping (with command strip and flags -S -p) in  /nix/store/hba672kq269jwsfrbliq5ckj6jd2w3qs-bundler-2.6.2/lib /nix/store/hba672kq269jwsfrbliq5ckj6jd2w3qs-bundler-2.6.2/bin
       > rewriting symlink /nix/store/hba672kq269jwsfrbliq5ckj6jd2w3qs-bundler-2.6.2/nix-support/gem-meta/spec to be relative to /nix/store/hba672kq269jwsfrbliq5ckj6jd2w3qs-bundler-2.6.2
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > both $pname and $versionCheckProgram are empty, so we don't know which program to run the versionCheckPhase upon
       For full logs, run 'nix log /nix/store/c1aknjglajkpa7j9n5kv40x84grnkql7-bundler-2.6.2.drv'.
