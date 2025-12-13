From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Sat, 13 Dec 2025 19:55:07 +0000
Message-ID: <344025.c3649753855@nixpkgs.nixlore.dev>
In-Reply-To: <344025@nixpkgs.nixlore.dev>
References: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025#issuecomment-3649753855
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```nix
  environment.systemPackages = with pkgs.kdePackages; [
    kdepim-addons
    akonadi-calendar
    akonadi-import-wizard
  ];

  programs.kde-pim = {
    enable = true;
    kontact = true;
    merkuro = true;
  };
```
700 MB of downloads later and most of the merkuro-* functionality still doesn't work. I think this module should be scrapped.
