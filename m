From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 18 Aug 2025 17:55:37 +0000
Message-ID: <415184.c3197886013@nixpkgs.nixlore.dev>
In-Reply-To: <415184@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#issuecomment-3197886013
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for taking the time to package SnapPy and its dependencies! May I suggest adding a small [pkgs/by-name/sn/snappy-topology/package.nix](https://github.com/alejo7797/nixpkgs/blob/796aea05d95cb67ae682cb3c15277fc34ccd43b8/pkgs/by-name/sn/snappy-topology/package.nix) wrapper?
> 
> The attribute name is not too important, but unfortunately `pkgs.snappy` is taken. I think `snappy-topology` is okay; I couldn't find any recommendations upstream.

OK it has been added.
