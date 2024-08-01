From: "Marin-Kitagawa" <Marin-Kitagawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waveterm: init v0.7.6
Date: Thu, 01 Aug 2024 17:44:09 +0000
Message-ID: <330918.c2263618554@nixpkgs.nixlore.dev>
In-Reply-To: <330918@nixpkgs.nixlore.dev>
References: <330918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330918#issuecomment-2263618554
X-GitHub-Login: Marin-Kitagawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElrohirGT
From within the repo
```sh
cd ./pkgs/applications/terminal-emulators/waveterm
nix-build default.nix
```
or
```sh
cd ./pkgs/applications/terminal-emulators/waveterm
nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
```
