From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libheif: 1.15.2 -> 1.17.6, python3Packages.pillow-heif: 0.14.0 -> 0.15.0
Date: Thu, 07 Mar 2024 09:21:34 +0000
Message-ID: <274003.c1983073173@nixpkgs.nixlore.dev>
In-Reply-To: <274003@nixpkgs.nixlore.dev>
References: <274003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274003#issuecomment-1983073173
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installed `libheif-*.cmake` files contain broken paths, which consequently breaks packages:
- `krita` https://hydra.nixos.org/build/252007205/nixlog/3/tail
- `ansel` https://hydra.nixos.org/build/252294694/nixlog/2/tail
