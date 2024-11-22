From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] signal-desktop: move to pkgs/by-name; signal-desktop{x86_64-linux, aarch64-linux, darwin}: 7.33.0 -> 7.34.0; add myself to maintainers
Date: Fri, 22 Nov 2024 18:06:33 +0000
Message-ID: <358187.c2494453652@nixpkgs.nixlore.dev>
In-Reply-To: <358187@nixpkgs.nixlore.dev>
References: <358187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358187#issuecomment-2494453652
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy So should the different calls for each systems/arch be moved into `all-packages.nix` instead? And in that case, what should happen to `package.nix` (as it's whole content would be moved)?
