From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: melonDS: fails to resolve audio backends when launched on NixOS due to missing `pipewire-0.3` symbols
Date: Tue, 10 Jun 2025 17:51:02 +0000
Message-ID: <409850.c2960144957@nixpkgs.nixlore.dev>
In-Reply-To: <409850@nixpkgs.nixlore.dev>
References: <409850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409850#issuecomment-2960144957
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with Okular.
I am running a Flake with 25.05.
Okular is installed as the  system package `kdePackages.okular`

Pipewire is installed with 
```nix
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
```
