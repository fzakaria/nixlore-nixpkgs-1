From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Tue, 13 May 2025 08:05:11 +0000
Message-ID: <370710.c2875458564@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-2875458564
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not posting this earlier, I've got ARM running and ripping and transcoding here: https://github.com/xieve/dotfiles/blob/39fb3d5b2c1fd6e8a04bcebe0d31979045cc82ef/nixos/modules/automatic-ripping-machine.nix

If you use flakes, you can add `xieve.url = "github:xieve/dotfiles?dir=nixos";` to your inputs and then import `xieve.nixosModules.automatic-ripping-machine`.

This is currently using a heavily modified fork of ARM, because ARM previously had many hardcoded paths. I've been meaning to integrate the nix package and module into my fork and create a PR, but not gotten around to it yet.
