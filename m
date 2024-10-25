From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: UpdateUI: skip show logodlmopen steamui.so failed: /lib32/libcairo.so.2: undefined symbol: pixman_image_set_dither
Date: Fri, 25 Oct 2024 16:44:51 +0000
Message-ID: <351023.c2438302597@nixpkgs.nixlore.dev>
In-Reply-To: <351023@nixpkgs.nixlore.dev>
References: <351023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351023#issuecomment-2438302597
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
hardware.graphics = {
  enable = true;
  extraPackages = [
    pkgs.gamescope
    pkgs.libva
    pkgs.libvdpau
    pkgs.libvdpau-va-gl
    pkgs.mangohud
    pkgs.mesa
    pkgs.vaapiVdpau
  ];
  extraPackages32 = [
    pkgs.gamescope
    pkgs.mangohud
    pkgs.mesa
  ];
};
```
