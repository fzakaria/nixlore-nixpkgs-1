From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.pkgs: improve symlinks
Date: Sun, 01 Dec 2024 19:16:38 +0000
Message-ID: <321932.c2510214670@nixpkgs.nixlore.dev>
In-Reply-To: <321932@nixpkgs.nixlore.dev>
References: <321932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321932#issuecomment-2510214670
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * texlivePackages.collection-bibtexextra

Uhm, `nix-build -A texlivePackages.collection-bibtextra` works fine when launched manually (on x86 darwin). More worringly, `texlivePackages.collection-basic` was problematic on your first run, but not later. I guess you built collection-basic by hand, and nixpkgs-review was satisfied with it as side effect. That's bad!
