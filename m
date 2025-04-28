From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtsvg. Qt introduced by sdl3 dependency.
Date: Mon, 28 Apr 2025 11:56:49 +0000
Message-ID: <400479.c2835006029@nixpkgs.nixlore.dev>
In-Reply-To: <400479@nixpkgs.nixlore.dev>
References: <400479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400479#issuecomment-2835006029
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the above shows a more complete listing from SDL2_image to the qt inclusion

`
nix run github:tiiuae/sbomnix#nixgraph -- .#nixosConfigurations.nvidia-jetson-orin-agx-debug-from-x86_64.pkgs.SDL2_image --depth 100 --buildtime --inverse="qtsvg" --colorize="qtsvg" 
`
