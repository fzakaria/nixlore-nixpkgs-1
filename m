From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic: add orca (screen reader) support
Date: Wed, 18 Jun 2025 13:42:02 +0000
Message-ID: <417847.c2984275526@nixpkgs.nixlore.dev>
In-Reply-To: <417847@nixpkgs.nixlore.dev>
References: <417847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417847#issuecomment-2984275526
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./modules/services/x11/desktop-managers/cinnamon.nix:      services.orca.enable = mkDefault (notExcluded pkgs.orca);
./modules/services/x11/desktop-managers/pantheon.nix:      services.orca.enable = mkDefault (notExcluded pkgs.orca);
./modules/services/x11/desktop-managers/plasma5.nix:      services.orca.enable = mkDefault true;
./modules/services/desktop-managers/plasma6.nix:    services.orca.enable = mkDefault true;
./modules/services/desktop-managers/gnome.nix:      services.orca.enable = notExcluded pkgs.orca;
```
