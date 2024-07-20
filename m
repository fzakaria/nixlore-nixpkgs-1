From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Sat, 20 Jul 2024 07:30:33 +0000
Message-ID: <328350.c2240992676@nixpkgs.nixlore.dev>
In-Reply-To: <328350@nixpkgs.nixlore.dev>
References: <328350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328350#issuecomment-2240992676
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll report this issue upstream. Currently waiting for the salsa admins to approve my request to create an account there.

I also tried the quick fix of replacing `imagemagick` with `imagemagick6` in the derivation ([1](https://github.com/NixOS/nixpkgs/blob/ef1525d313ebb81803193719a74d053f52e88975/pkgs/tools/misc/diffoscope/default.nix#L40), [2](https://github.com/NixOS/nixpkgs/blob/ef1525d313ebb81803193719a74d053f52e88975/pkgs/tools/misc/diffoscope/default.nix#L216)), but it seems that there is a whole bunch of [vulnerabilities](https://github.com/NixOS/nixpkgs/blob/ef1525d313ebb81803193719a74d053f52e88975/pkgs/applications/graphics/ImageMagick/6.x.nix#L123) in the legacy ImageMagick v6 series.
