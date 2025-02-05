From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Wed, 05 Feb 2025 14:23:24 +0000
Message-ID: <375185.c2636991707@nixpkgs.nixlore.dev>
In-Reply-To: <375185@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#issuecomment-2636991707
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed, you have a `xtensale` in `parse.nix`, but I don't know how to use it.

~~Please test https://github.com/NickCao/nixpkgs/commit/242c187bcf210c4f9fc86be73902abe5dcf046d4, just replace `pkgsCross.xtensa-lx106-embedded.buildPackages.gcc` with `pkgsCross.xtensale-lx106-embedded.buildPackages.gcc`.~~ Edit: gcc is not recognizing the xtensale target, nvm.

Try https://github.com/NickCao/nixpkgs/commit/9f3d61fabbb6464793e683bffdb887a1f12ccb7a
