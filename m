From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: 0.22 -> 0.23
Date: Wed, 12 Feb 2025 01:25:28 +0000
Message-ID: <380455.c2652429080@nixpkgs.nixlore.dev>
In-Reply-To: <380455@nixpkgs.nixlore.dev>
References: <380455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380455#issuecomment-2652429080
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay that one is fixed. The dashboard loads and appears fully functional, however, it does not have an image and I get this error about QML:
```
> wivrn
Driver "NvidiaProprietary" "565.77.0.0"
qrc:/qt/qml/io/github/wivrn/wivrn/qml/Main.qml:176:17: QML QQuickImage: Error decoding: qrc:/qt/qml/io/github/wivrn/wivrn/qml/wivrn.svg: Unsupported image format
QSystemTrayIcon::setVisible: No Icon set
qml: Settings at 
adb found at "/run/current-system/sw/bin/adb"
```
I was told that the image is embedded in the binary so it's likely a dependency issue. Working on that now
