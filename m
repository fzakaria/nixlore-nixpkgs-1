From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Sat, 26 Oct 2024 20:37:19 +0000
Message-ID: <330049.c2439729553@nixpkgs.nixlore.dev>
In-Reply-To: <330049@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#issuecomment-2439729553
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but eval isn't failing locally for me even using master
> 
> It will probably fail during `nix build -f pkgs/top-level/release.nix release-checks`

Indeed it does. What's different about this than building with `nix-build -A linuxPackages_latest.corefreq` ?
