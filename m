From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server-fhs: Can't build on darwin
Date: Mon, 19 May 2025 11:56:53 +0000
Message-ID: <408666.c2890738190@nixpkgs.nixlore.dev>
In-Reply-To: <408666@nixpkgs.nixlore.dev>
References: <408666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408666#issuecomment-2890738190
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```session
$ nix build github:arunoruto/flake#copilot-language-server-fhs -L
do you want to allow configuration setting 'extra-substituters' to be set to 'https://nix-community.cachix.org https://colmena.cachix.org' (y/N)? n
do you want to permanently mark this value as untrusted (y/N)? 
warning: ignoring untrusted flake configuration setting 'extra-substituters'.
Pass '--accept-flake-config' to trust it
do you want to allow configuration setting 'extra-trusted-public-keys' to be set to 'nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs= colmena.cachix.org-1:7BzpDnjjH8ki2CT3f6GdOk7QAzPOl+1t3LvTLXqYcSg=' (y/N)? 
do you want to permanently mark this value as untrusted (y/N)? 
warning: ignoring untrusted flake configuration setting 'extra-trusted-public-keys'.
Pass '--accept-flake-config' to trust it
error: flake 'github:arunoruto/flake' does not provide attribute 'packages.aarch64-darwin.copilot-language-server-fhs', 'legacyPackages.aarch64-darwin.copilot-language-server-fhs' or 'copilot-language-server-fhs'

$ nix build github:arunoruto/flake#copilot-language-server-fhs -L --accept-flake-config
error: flake 'github:arunoruto/flake' does not provide attribute 'packages.aarch64-darwin.copilot-language-server-fhs', 'legacyPackages.aarch64-darwin.copilot-language-server-fhs' or 'copilot-language-server-fhs'
```

Instead of asking me to build your `flake` repo, what about trying to build a fork of nixpkgs?
