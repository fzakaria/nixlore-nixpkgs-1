From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Fri, 21 Feb 2025 19:42:30 +0000
Message-ID: <380683.r2634062900@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#pullrequestreview-2634062900
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add a test for this in `pkgs/test/stdenv/no-broken-symlinks.nix` and target `staging`.
