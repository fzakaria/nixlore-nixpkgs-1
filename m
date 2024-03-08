From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-03-01
Date: Fri, 08 Mar 2024 10:00:20 +0000
Message-ID: <292500.c1985397452@nixpkgs.nixlore.dev>
In-Reply-To: <292500@nixpkgs.nixlore.dev>
References: <292500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292500#issuecomment-1985397452
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.debugpy` tests hang
  https://hydra.nixos.org/build/252462132
  Looks like a reproducible regression against nixpkgs master, for both linuxes and both pythons
  maintainer: @kira-bruneau
