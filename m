From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to export NIX_XDG_DESKTOP_PORTAL_DIR to user systemd environment under sway too
Date: Wed, 20 Nov 2024 14:42:19 +0000
Message-ID: <357464.c2488768832@nixpkgs.nixlore.dev>
In-Reply-To: <357464@nixpkgs.nixlore.dev>
References: <357464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357464#issuecomment-2488768832
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for these details. How do you configure `sway` in your NixOS host config? It looks to me like something's missing, because the `xdg` [NixOS module](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/config/xdg/portal.nix#L159) should already set `NIX_XDG_DESKTOP_PORTAL_DIR` in your environment (it does for me, I see the variable).

Do you use `programs.sway.enable = true;`?
