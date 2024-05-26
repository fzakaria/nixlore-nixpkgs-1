From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: 1.5.06 -> 1.6.00
Date: Sun, 26 May 2024 23:14:30 +0000
Message-ID: <308442.c2132427793@nixpkgs.nixlore.dev>
In-Reply-To: <308442@nixpkgs.nixlore.dev>
References: <308442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308442#issuecomment-2132427793
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hzeller: I'm using gnome, so that might be it. There's also the inherent impurity of having different environments (specifically variables here, as you describe :)

`QT_PLUGIN_PATH` is set for me though, so I'm not sure why that'd fix it.
```sh
$ env | grep QT_PLUGIN_PATH                                                          
QT_PLUGIN_PATH=/nix/store/df28lbg06y1d9my88qn29vga4911lq83-fcitx5-with-addons-5.1.9/lib/qt-6/plugins
```

Have you dug further since you commented?
