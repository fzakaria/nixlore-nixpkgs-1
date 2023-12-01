From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-config.drv` fails to build with nix from master
Date: Fri, 01 Dec 2023 07:44:11 +0000
Message-ID: <271146.c1835625262@nixpkgs.nixlore.dev>
In-Reply-To: <271146@nixpkgs.nixlore.dev>
References: <271146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271146#issuecomment-1835625262
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, but it's not an error from the Nix side, it's the NixOS module code that rewrites warnings into hard errors :grimacing: 

https://github.com/NixOS/nixpkgs/blob/67be70a859530f6f7c358568eaa6ab0d84b36b01/nixos/modules/config/nix.nix#L118-L122
