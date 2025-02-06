From: "Dreaming-Codes" <Dreaming-Codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: xdg-open not working
Date: Thu, 06 Feb 2025 22:55:50 +0000
Message-ID: <379873.c2641305934@nixpkgs.nixlore.dev>
In-Reply-To: <379873@nixpkgs.nixlore.dev>
References: <379873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379873#issuecomment-2641305934
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mentioned having both the NixOS module and the HM module enabled. Can you set the HM module's packages to `null` as described [here](https://wiki.hyprland.org/Nix/Hyprland-on-Home-Manager/#using-the-home-manager-module-with-nixos)?

Thanks, this was the issue
