From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {xorgproto,lndir,bcdtopcf,imake,sessreg}: refactor and move to pkgs/by-name from xorg namespace
Date: Fri, 06 Jun 2025 13:11:32 +0000
Message-ID: <402102.c2949232557@nixpkgs.nixlore.dev>
In-Reply-To: <402102@nixpkgs.nixlore.dev>
References: <402102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402102#issuecomment-2949232557
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually i think the aarch64-darwin builder stopped due to lndir before it could finish building the other packages

@Samasaur1 can you also build the other 4 packages on aarch64-darwin?
```sh
nom build github:quantenzitrone/nixpkgs/xorg-migrate-unstable-base-fixed#{xorgproto,bcdtopcf,imake,sessreg}
```
