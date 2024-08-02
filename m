From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Fri, 02 Aug 2024 11:12:05 +0000
Message-ID: <328272.c2265135886@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#issuecomment-2265135886
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current size stats:

Before:
`pkgs/development/r-modules`: 4928kB
`nixpkgs.tar.gz`: 42704kB

After:
`pkgs/development/r-modules`: 6252kB
`nixpkgs.tar.gz`: 42764kB

---
Note: after this PR, `cran-packages.json` will become the second largest file in the repo, previously `cran-packages.nix` was the third largest.
