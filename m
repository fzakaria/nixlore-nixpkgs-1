From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/stdenv/linux: add powerpc64-unknown-linux-gnuabielfv1 bootstrap-files
Date: Wed, 09 Jul 2025 05:23:32 +0000
Message-ID: <423133.c3051161981@nixpkgs.nixlore.dev>
In-Reply-To: <423133@nixpkgs.nixlore.dev>
References: <423133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423133#issuecomment-3051161981
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
puna@HC ~/D/nixpkgs (master)> nix-build --no-out-link . --arg localSystem '(import ./lib).systems.examples.ppc64-elfv1' -A stdenv
/nix/store/2iaf0ah2c1mz2yhz4zwxr7dj5w7n4i56-stdenv-linux
puna@HC ~/D/nixpkgs (master)> nix-build --no-out-link . --arg localSystem '(import ./lib).systems.examples.ppc64-elfv1' -A hello
/nix/store/f8c1s9nw47nq90133jdi10jmmqi2w2ga-hello-2.12.2
puna@HC ~/D/nixpkgs (master)> /nix/store/f8c1s9nw47nq90133jdi10jmmqi2w2ga-hello-2.12.2/bin/hello 
Hello, world!
```

These seem to work fine.
