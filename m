From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.mkDerivation: patches with renames fail to apply
Date: Tue, 07 Jan 2025 22:22:36 +0000
Message-ID: <370363.c2576341697@nixpkgs.nixlore.dev>
In-Reply-To: <370363@nixpkgs.nixlore.dev>
References: <370363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370363#issuecomment-2576341697
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you manually run the commands that fetchpatch2 runs (lsdiff and filterdiff), you can see that indeed pure renames without content changes are dropped by both commands. This is an upstream issue though. Solving this in nixpkgs would probably be hacky.

This is also mentioned in https://github.com/NixOS/nixpkgs/issues/266556.
