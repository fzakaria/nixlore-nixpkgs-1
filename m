From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: xdg-open not working
Date: Thu, 06 Feb 2025 19:03:23 +0000
Message-ID: <379873.c2640752365@nixpkgs.nixlore.dev>
In-Reply-To: <379873@nixpkgs.nixlore.dev>
References: <379873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379873#issuecomment-2640752365
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mentioned having both the NixOS module and the HM module enabled. Can you set the HM module's packages to `null` as described [here](https://wiki.hyprland.org/Nix/Hyprland-on-Home-Manager/#using-the-home-manager-module-with-nixos)?
