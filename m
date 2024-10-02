From: "mdietrich16" <mdietrich16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM astronaut theme does not work (not qt6 compatible?)
Date: Wed, 02 Oct 2024 12:53:43 +0000
Message-ID: <343702.c2388574733@nixpkgs.nixlore.dev>
In-Reply-To: <343702@nixpkgs.nixlore.dev>
References: <343702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343702#issuecomment-2388574733
X-GitHub-Login: mdietrich16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried
```nix
  sddm-astronaut = pkgs.sddm-astronaut.override {
    themeConfig = {
      Background = ../../.config/pictures/wallhaven-pastel-island.png;
    };
  };
```
but I get the following error: `evaluation aborted with the following error message: 'generators.mkValueStringDefault: this value is not supported: "/nix/store/3r7b1hdr39nr6z09a431f91jqvz1d3rg-source/.config/pictures/wallhaven-pastel-island.png"'`
I guess passing in a Nix store path is not valid.
