From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacti: init at 7.0
Date: Tue, 25 Feb 2025 01:21:43 +0000
Message-ID: <384916.c2680119815@nixpkgs.nixlore.dev>
In-Reply-To: <384916@nixpkgs.nixlore.dev>
References: <384916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384916#issuecomment-2680119815
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passes cleanly with these static linters:
```
nix run github:nix-community/nixpkgs-lint -- ./package.nix
```
```
nix-shell -p deadnix
deadnix
```
```
nix run nixpkgs#statix -- check
```
