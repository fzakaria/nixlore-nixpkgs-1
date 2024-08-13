From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot build cabal-install
Date: Tue, 13 Aug 2024 23:07:16 +0000
Message-ID: <333921.c2287359324@nixpkgs.nixlore.dev>
In-Reply-To: <333921@nixpkgs.nixlore.dev>
References: <333921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333921#issuecomment-2287359324
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cabal-install is available from Hydra for x86_64-linux at least on a58bc8ad779:

```console
$ git checkout nixos-unstable
$ git rev-parse HEAD
a58bc8ad779655e790115244571758e8de055e3d
$ nix-build -A cabal-install
/nix/store/133z8zilcav6b03bw6sp4fc5a2v72fb9-cabal-install-3.12.1.0
```

Are you building on a different arch?
