From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpat: init at 1.3.0
Date: Tue, 25 Feb 2025 01:22:29 +0000
Message-ID: <384907.c2680120687@nixpkgs.nixlore.dev>
In-Reply-To: <384907@nixpkgs.nixlore.dev>
References: <384907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384907#issuecomment-2680120687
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
