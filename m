From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {xorgproto,lndir,bcdtopcf,imake,sessreg}: refactor and move to pkgs/by-name from xorg namespace
Date: Sun, 01 Jun 2025 20:02:38 +0000
Message-ID: <402102.c2927803670@nixpkgs.nixlore.dev>
In-Reply-To: <402102@nixpkgs.nixlore.dev>
References: <402102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402102#issuecomment-2927803670
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sheesh the check-running on anything other than x86_64-linux takes ages
Is there any way i can run the aarch64-darwin checks on x86_64-linux?
I tried `nix build .#pkgsCross.aarch64-darwin.lndir` but `cctools` is apparantly required but not available on linux.
