From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.pkgs: improve symlinks
Date: Mon, 02 Dec 2024 01:09:46 +0000
Message-ID: <321932.c2510362864@nixpkgs.nixlore.dev>
In-Reply-To: <321932@nixpkgs.nixlore.dev>
References: <321932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321932#issuecomment-2510362864
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * texlivePackages.collection-bibtexextra
> 
> Uhm, `nix-build -A texlivePackages.collection-bibtextra` works fine when launched manually (on x86 darwin). More worringly, `texlivePackages.collection-basic` was problematic on your first run, but not later. I guess you built collection-basic by hand, and nixpkgs-review was satisfied with it as side effect. That's bad!

Right, that was the story. Bizarre.
