From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.ncurses5
Date: Fri, 03 May 2024 16:37:33 +0000
Message-ID: <308784.c2093370646@nixpkgs.nixlore.dev>
In-Reply-To: <308784@nixpkgs.nixlore.dev>
References: <308784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308784#issuecomment-2093370646
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build ".#pkgsi686Linux.ncurses5^*"` builds for me and dev contains the files it should @ d88e2d581fee6aa0daaea9551628684c5d5eb3cd (current master)

Do `nix build nixpkgs#pkgsi686Linux.ncurses5 --rebuild`
