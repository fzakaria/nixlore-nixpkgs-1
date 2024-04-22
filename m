From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: skanpage: failing to start on sway
Date: Mon, 22 Apr 2024 11:34:03 +0000
Message-ID: <305959.c2069164942@nixpkgs.nixlore.dev>
In-Reply-To: <305959@nixpkgs.nixlore.dev>
References: <305959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305959#issuecomment-2069164942
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the style to breeze using qt.style doesn't change the qt5 skanpage, kde skanpage now fails with
```
QQmlApplicationEngine failed to load component
qrc:/qml/MainWindow.qml: module "breeze" is not installed
```

(despite actually having set the style, as well as having installed kdePackages.breeze when it didn't work at first, but that had no effect)

To note: My own QT6 application (swaymux) has worked perfectly at any point in these experiments, and same holds true for other kde apps like dolphin (although the styling does weird things if i set breeze, but that isn't the point right now). Literally only skanpage is giving me trouble...
