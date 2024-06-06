From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 24.0.8 -> 24.1.1
Date: Thu, 06 Jun 2024 04:33:05 +0000
Message-ID: <317633.c2151393667@nixpkgs.nixlore.dev>
In-Reply-To: <317633@nixpkgs.nixlore.dev>
References: <317633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317633#issuecomment-2151393667
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some progress until directx-headers is updated.
```
nix-repl> :lf github:ExpidusOS/nixpkgs/feat/directx-headers-1-613-0
Added 15 variables.

nix-repl> directx-headers = legacyPackages.aarch64-linux.directx-headers

nix-repl> :lf github:ExpidusOS/nixpkgs/feat/mesa-24-1-1
Added 15 variables.

nix-repl> legacyPackages.aarch64-linux.mesa.override { inherit directx-headers; }
«derivation /nix/store/qkiscdn80vn9hihnpkqlb9j1d4gg5rz1-mesa-24.1.1.drv»
```
