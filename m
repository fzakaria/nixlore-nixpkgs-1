From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] signal-desktop: move to pkgs/by-name; signal-desktop{x86_64-linux, aarch64-linux, darwin}: 7.33.0 -> 7.34.0; add myself to maintainers
Date: Fri, 22 Nov 2024 17:30:32 +0000
Message-ID: <358187.c2494378869@nixpkgs.nixlore.dev>
In-Reply-To: <358187@nixpkgs.nixlore.dev>
References: <358187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358187#issuecomment-2494378869
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the line or using the one suggested by `nixpkgs-vet` both work fine with `nix-build -A signal-desktop`. However, it fails when running `nix build .#signal-desktop`, which works with the current line that is falling the `nixpkgs-vet` check.
