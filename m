From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add myself as maintainer to a bunch of packages
Date: Fri, 03 Jan 2025 10:16:15 +0000
Message-ID: <370535.c2568992272@nixpkgs.nixlore.dev>
In-Reply-To: <370535@nixpkgs.nixlore.dev>
References: <370535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370535#issuecomment-2568992272
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Some new/changed Nix files are not properly formatted
Please format them using the Nixpkgs-specific `nixfmt` by going to the Nixpkgs root directory, running `nix-shell`, then:
nixfmt 'pkgs/applications/version-management/git-absorb/default.nix' 'pkgs/applications/version-management/git-annex-metadata-gui/default.nix' 'pkgs/applications/version-management/git-fame/default.nix' 'pkgs/applications/version-management/git-gone/default.nix' 'pkgs/applications/version-management/git-quickfix/default.nix' 'pkgs/by-name/bl/blesh/package.nix' 'pkgs/by-name/no/nom/package.nix' 'pkgs/by-name/ri/rip2/package.nix' 'pkgs/development/tools/rust/cargo-c/default.nix' 'pkgs/development/tools/rust/cargo-pgrx/default.nix'
```
