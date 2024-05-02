From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM does not inherit XKB layout
Date: Thu, 02 May 2024 08:30:25 +0000
Message-ID: <307882.c2089895671@nixpkgs.nixlore.dev>
In-Reply-To: <307882@nixpkgs.nixlore.dev>
References: <307882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307882#issuecomment-2089895671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔 I think I remember now. Those where for the display configuration and for the touchpad to work correctly.

The keyboard layout is done through xkb and we needed to move it here https://github.com/NixOS/nixpkgs/blob/2e9d7dca27336d8b75baa53c782e9ba94f8da2ab/nixos/modules/services/misc/graphical-desktop.nix#L23-L32 so using services.xserver.xkb options should fix that.

XKB should probably be the next target after #304902
