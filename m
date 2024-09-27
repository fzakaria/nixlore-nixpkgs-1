From: "HVinther" <HVinther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors when loading RCDT provided by rPackages.RCDT
Date: Fri, 27 Sep 2024 08:29:10 +0000
Message-ID: <344213.c2378738294@nixpkgs.nixlore.dev>
In-Reply-To: <344213@nixpkgs.nixlore.dev>
References: <344213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344213#issuecomment-2378738294
X-GitHub-Login: HVinther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now also removed R and all R-packages from my host system. Now when I call .libPaths() from a nix-shell R session only nix/store paths are returned wether from a rix written expression or from a temporary shell. In both cases the graphics issue persists. Ie. either rgl fails to connect to an X11 display if the shell is pure and the XAUTHORITY is unkeept or there is a seqfault on load.
