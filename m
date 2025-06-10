From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Brother DCP-T430W Printer Driver
Date: Tue, 10 Jun 2025 20:35:14 +0000
Message-ID: <415547.c2960517915@nixpkgs.nixlore.dev>
In-Reply-To: <415547@nixpkgs.nixlore.dev>
References: <415547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415547#issuecomment-2960517915
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on: https://github.com/NixOS/nixpkgs/blob/3e3afe5174c561dee0df6f2c2b2236990146329f/pkgs/by-name/cu/cups-brother-dcpt725dw/package.nix#L102C19-L102C54

you will find it saying `Brother DCP-T725DW printer driver` that's a different model name i assume (brother printers have a good Linux support reputation so maybe you didn't need to install a driver in the first place)

but just to be extra sure did you enable cups/printing service using `services.printing.enable` in your nix config ?
try it first and see if that fixes the issue
