From: "fisuri" <fisuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: dark background
Date: Sun, 16 Feb 2025 12:49:59 +0000
Message-ID: <382543.c2661417756@nixpkgs.nixlore.dev>
In-Reply-To: <382543@nixpkgs.nixlore.dev>
References: <382543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382543#issuecomment-2661417756
X-GitHub-Login: fisuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use amdvlk.
```nix
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        libva-utils
        vaapiVdpau
      ];
    };
```
Everything I use
