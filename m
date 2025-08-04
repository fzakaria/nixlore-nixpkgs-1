From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Mon, 04 Aug 2025 07:50:03 +0000
Message-ID: <422562.r3083034261@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#pullrequestreview-3083034261
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than the small things mentioned here, there is also:

1. with the move to `pkgs/by-name`, you need to drop the reference in `pkgs/top-level/all-packages.nix`
2. with the move to `pkgs/by-name`, you need to pass in `qt6Packages` and drop the main `qttools, wrapQtAppsHook` et al arguments.
3. fix merge conflicts
