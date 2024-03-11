From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthingtray: install app bundle in `/Applications`
Date: Mon, 11 Mar 2024 08:40:33 +0000
Message-ID: <293766.c1987882175@nixpkgs.nixlore.dev>
In-Reply-To: <293766@nixpkgs.nixlore.dev>
References: <293766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293766#issuecomment-1987882175
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `syncthingtray-qt6` as default broke Syncthing tray for my GNOME system. Seems some library is missing:
```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
QApplication: invalid style override 'adwaita-dark' passed, ignoring it.
        Available styles: Windows, Fusion
```
I'll see if I can make a patch
