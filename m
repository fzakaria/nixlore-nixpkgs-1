From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensoundmeter: init at 1.3
Date: Fri, 09 Feb 2024 21:21:14 +0000
Message-ID: <287443.c1936619667@nixpkgs.nixlore.dev>
In-Reply-To: <287443@nixpkgs.nixlore.dev>
References: <287443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287443#issuecomment-1936619667
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't start for me.
```
❯ OpenSoundMeter
Invalid QML element name "meta::Filter"; type names must begin with an uppercase letter
Invalid QML element name "meta::Measurement"; type names must begin with an uppercase letter
Invalid QML element name "meta::Windowing"; type names must begin with an uppercase letter
QQmlApplicationEngine failed to load component
qrc:/main.qml:119:9: Type Charts unavailable
qrc:/Charts.qml:45:10: Type Chart unavailable
qrc:/Chart.qml:21:1: module "QtGraphicalEffects" is not installed
```
Also I believe that new packages should be added to pkgs/by-name:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
