From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: skanpage: failing to start on sway
Date: Tue, 23 Apr 2024 01:50:19 +0000
Message-ID: <305959.c2071263520@nixpkgs.nixlore.dev>
In-Reply-To: <305959@nixpkgs.nixlore.dev>
References: <305959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305959#issuecomment-2071263520
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`env QT_STYLE_OVERRIDE= nix run nixpkgs#kdePackages.skanpage --impure` seems to work for me on sway, despite some (I guess spurious) errors:

```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
kf.kirigami.platform: Failed to find a Kirigami platform plugin for style "Fusion"
Cannot initialize model with data QJsonObject(). missing: QJsonValue(string, "urls")
qrc:/qml/ExportWindow.qml:127: TypeError: Value is null and could not be converted to an object
qrc:/qml/ShareWindow.qml:135: TypeError: Value is null and could not be converted to an object
```
