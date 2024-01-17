From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mesa (aarch64)
Date: Wed, 17 Jan 2024 05:46:32 +0000
Message-ID: <281439.c1894980536@nixpkgs.nixlore.dev>
In-Reply-To: <281439@nixpkgs.nixlore.dev>
References: <281439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281439#issuecomment-1894980536
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix log /nix/store/axzm7rxbdz1xvz25hgxlc27rv1wck626-mesa-24.0.0.drv

We do not have mesa-24.x in nixpkgs anywhere (23.3.3 at newest), so that's surely a change on your side, causing this conflict.
