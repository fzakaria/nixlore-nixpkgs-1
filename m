From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6.1 system settings pages fail to load without kdePackages.kirigami
Date: Wed, 03 Jul 2024 18:44:32 +0000
Message-ID: <324364.c2206973984@nixpkgs.nixlore.dev>
In-Reply-To: <324364@nixpkgs.nixlore.dev>
References: <324364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324364#issuecomment-2206973984
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should definitely be included in the default Plasma install. Can you post your configuration?

I think this is the only kde related config that I have:
```
  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
```
I added this to install the package:
```
users.users.mk.packages = with pkgs; [
      kdePackages.kirigami
    ];
  };
```
