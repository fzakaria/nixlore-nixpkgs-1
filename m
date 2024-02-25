From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] river-filtile: init at 1.2.1
Date: Sun, 25 Feb 2024 18:33:23 +0000
Message-ID: <291392.r1899728657@nixpkgs.nixlore.dev>
In-Reply-To: <291392@nixpkgs.nixlore.dev>
References: <291392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291392#pullrequestreview-1899728657
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## Commit standard
Commits for package initialization must follow this convention:
`pkg-name: init at <version>` so in this case your commit must be.
`river-filtile: init at 1.1.0`

## Maintainer Status
It is preferred that the packages you add have a maintainer.
Consider adding yourself?

## File structure
Consider adding the package to `pkgs/by-name/ri/river-filtile/package.nix`.
If not use the `callPackage` in the `pkgs/top-level/all-packages.nix` function to include your contribution into the nixpkgs package set.
