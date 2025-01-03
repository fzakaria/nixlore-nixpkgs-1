From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add myself as maintainer to a bunch of packages
Date: Fri, 03 Jan 2025 11:09:17 +0000
Message-ID: <370535.c2569058637@nixpkgs.nixlore.dev>
In-Reply-To: <370535@nixpkgs.nixlore.dev>
References: <370535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370535#issuecomment-2569058637
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assumed that too, but the GHA job suggests this:

```
nix run nixpkgs#nixfmt -- nixfmt 'pkgs/applications/version-management/git-absorb/default.nix' 'pkgs/applications/version-management/git-annex-metadata-gui/default.nix' 'pkgs/applications/version-management/git-fame/default.nix' 'pkgs/applications/version-management/git-gone/default.nix' 'pkgs/applications/version-management/git-quickfix/default.nix' 'pkgs/by-name/bl/blesh/package.nix' 'pkgs/by-name/no/nom/package.nix' 'pkgs/by-name/ri/rip2/package.nix' 'pkgs/development/tools/rust/cargo-c/default.nix' 'pkgs/development/tools/rust/cargo-pgrx/default.nix'
```

And if I run this command, the diff does not show a single maintainer line change, but only other stuff being formatted...
