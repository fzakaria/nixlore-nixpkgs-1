From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geant4: Non-failing error on build, won't run
Date: Mon, 24 Feb 2025 21:15:53 +0000
Message-ID: <383503.c2679666818@nixpkgs.nixlore.dev>
In-Reply-To: <383503@nixpkgs.nixlore.dev>
References: <383503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383503#issuecomment-2679666818
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These messages are inconsequential. We don't install data files by default, you need to include  them via `geant4.data.*` packages. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ge/geant4/datasets.nix
