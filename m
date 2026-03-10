From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potential utility to install package icons
Date: Tue, 10 Mar 2026 14:56:35 +0000
Message-ID: <278256.c4032062723@nixpkgs.nixlore.dev>
In-Reply-To: <278256@nixpkgs.nixlore.dev>
References: <278256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278256#issuecomment-4032062723
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we could also extend `makeDesktopItem` and `InstallDesktopItem` to handle icons too
e.g.
```nix
makeDesktopItem {
  Icon = {
    # installs the icon to $out/share/icons/hicolor/256x256/apps/foobar.png
    source  = "${src}/res/foobar-icon.png";
    path = "256x256/apps";
    name = "foobar";
  };
}
```
