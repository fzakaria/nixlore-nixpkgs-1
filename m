From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.pkgsCross.i686-embedded.buildPackages.binutils: fails to build
Date: Fri, 09 May 2025 21:59:00 +0000
Message-ID: <404741.c2867954741@nixpkgs.nixlore.dev>
In-Reply-To: <404741@nixpkgs.nixlore.dev>
References: <404741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404741#issuecomment-2867954741
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke around Dec 2024: https://hydra.nixos.org/job/nixpkgs/cross-trunk/i686-embedded.libcCross.x86_64-linux/all . I think it's triggered by a switch to `gcc-14`.
