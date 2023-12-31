From: "lyoneel" <lyoneel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix channel 23.11: bluez and bluezFull conflict
Date: Sun, 31 Dec 2023 19:28:06 +0000
Message-ID: <276508.c1873022079@nixpkgs.nixlore.dev>
In-Reply-To: <276508@nixpkgs.nixlore.dev>
References: <276508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276508#issuecomment-1873022079
X-GitHub-Login: lyoneel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can add to your report, PS5 controllers are also not working since 23.11 update. I also was using bluezFull in 23.05 for the same issue you are describing.

Bluman does not report sixaxis plugin running, and configure flags seems to be in place `--enable-sixaxis`
https://github.com/NixOS/nixpkgs/blob/9dd7699928e26c3c00d5d46811f1358524081062/pkgs/os-specific/linux/bluez/default.nix#L88C20-L88C20
