From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Tue, 11 Jun 2024 11:26:01 +0000
Message-ID: <317772.c2160503383@nixpkgs.nixlore.dev>
In-Reply-To: <317772@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#issuecomment-2160503383
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PSA for those who came here via `git blame`:

Use
```
nix build github:nixos/nixpkgs/refs/pull/<PR_NUMBER>/merge#htmlDocs.nixosManual.x86_64-linux
```
Instead of
```
nix build github:nixos/nixpkgs/refs/pull/<PR_NUMBER>/merge#htmlDocs.nixosManual
```
