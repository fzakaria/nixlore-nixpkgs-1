From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-artwork.wallpapers.*: Update
Date: Wed, 29 May 2024 13:42:53 +0000
Message-ID: <314943.c2137450865@nixpkgs.nixlore.dev>
In-Reply-To: <314943@nixpkgs.nixlore.dev>
References: <314943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314943#issuecomment-2137450865
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 314943` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- budgie.budgie-gsettings-overrides
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.mint-artwork
- gnome.nixos-gsettings-overrides
- kdePackages.waylib (qt6Packages.waylib)
- kdePackages.waylib.bin (qt6Packages.waylib.bin)
- kdePackages.waylib.dev (qt6Packages.waylib.dev)
- pantheon.elementary-default-settings
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

---

Wallpaper in pantheon VM tests still appears fine, so I think the non-inits should be fine…
