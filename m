From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: 5.5.5 -> 5.6.6, python311Packages.xrootd: init at 5.6.6
Date: Sun, 11 Feb 2024 02:41:15 +0000
Message-ID: <285505.c1937401130@nixpkgs.nixlore.dev>
In-Reply-To: <285505@nixpkgs.nixlore.dev>
References: <285505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285505#issuecomment-1937401130
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285505` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- hepmc3
- ns-3
- python311Packages.hepmc3
- python312Packages.hepmc3
- root
- root.debug
- xfitter
- yoda-with-root

  9 packages built:

- python311Packages.xrootd
- python311Packages.xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
