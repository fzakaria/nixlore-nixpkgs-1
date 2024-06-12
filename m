From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add overridden versions of ollama to `all-packages.nix`
Date: Wed, 12 Jun 2024 12:51:18 +0000
Message-ID: <319205.c2162933282@nixpkgs.nixlore.dev>
In-Reply-To: <319205@nixpkgs.nixlore.dev>
References: <319205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319205#issuecomment-2162933282
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
nix build -f pkgs/top-level/release.nix release-checks
#              ^^ nixpkgs jobset ^^     ^^ job name ^^
```
or with the old CLI
```bash
nix-build pkgs/top-level/release.nix -A release-checks
```
