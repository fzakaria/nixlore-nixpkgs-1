From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chicago95: init at 3.0.1
Date: Tue, 20 Aug 2024 12:41:46 +0000
Message-ID: <335968.c2298765579@nixpkgs.nixlore.dev>
In-Reply-To: <335968@nixpkgs.nixlore.dev>
References: <335968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335968#issuecomment-2298765579
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This theme is quite nostalgic!

Two more things should be changed:
- The PR title and the commits should follow the [commit-conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions) (no parentheses).
The commit adding yourself to `maintainers.nix` should be `maintainers: add GabrielMaguire`.
- You have created your package in `pkgs/data/...` which requires you to add it to `pkgs/top-level-all-packages.nix`. You should simply use `pkgs/by-name` instead.
