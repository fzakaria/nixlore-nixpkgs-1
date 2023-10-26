From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 16.0.0 -> 17.0.1
Date: Thu, 26 Oct 2023 16:20:03 +0000
Message-ID: <263530.c1781442022@nixpkgs.nixlore.dev>
In-Reply-To: <263530@nixpkgs.nixlore.dev>
References: <263530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263530#issuecomment-1781442022
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix the darwin build: https://github.com/R-VdP/nixpkgs/commit/f730413377115ff2eb39b43235cb1a020b067347

@ljrk0: apple SDK stuff is not in the global namespace used by `callPackage`, so you need to explicitly add that in `all-packages.nix` (or the new `pkgs/by-name` file if that's used).
