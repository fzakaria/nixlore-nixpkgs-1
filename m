From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamviewer: 15.38.3 -> 15.49.2
Date: Sat, 13 Jan 2024 19:58:09 +0000
Message-ID: <276948.c1890753254@nixpkgs.nixlore.dev>
In-Reply-To: <276948@nixpkgs.nixlore.dev>
References: <276948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276948#issuecomment-1890753254
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR fails for me with:
```
teamviewer> auto-patchelf: 11 dependencies could not be satisfied
teamviewer> error: auto-patchelf could not satisfy dependency libQt5QuickTemplates2.so.5 wanted by /nix/store/69azqxbdnckw1hkwn2wcf9da7rbhpi8i-teamviewer-15.49.2/share/teamviewer/tv_bin/RTlib/qt/qml/QtQuick/Controls.2/libqtquickcontrols2plugin.so
teamviewer> error: auto-patchelf could not satisfy dependency libQt5QuickControls2.so.5 wanted by /nix/store/69azqxbdnckw1hkwn2wcf9da7rbhpi8i-teamviewer-15.49.2/share/teamviewer/tv_bin/RTlib/qt/qml/QtQuick/Controls.2/libqtquickcontrols2plugin.so
teamviewer> error: auto-patchelf could not satisfy dependency libQt5QuickTemplates2.so.5 wanted by /nix/store/69azqxbdnckw1hkwn2wcf9da7rbhpi8i-teamviewer-15.49.2/share/teamviewer/tv_bin/RTlib/qt/qml/QtQuick/Controls.2/Imagine/libqtquickcontrols2imaginestyleplugin.so
teamviewer> error: auto-patchelf could not satisfy dependency libQt5QuickControls2.so.5 wanted by /nix/store/69azqxbdnckw1hkwn2wcf9da7rbhpi8i-teamviewer-15.49.2/share/teamviewer/tv_bin/RTlib/qt/qml/QtQuick/Controls.2/Imagine/libqtquickcontrols2imaginestyleplugin.so
teamviewer> error: auto-patchelf could not satisfy dependency libQt5QuickTemplates2.so.5 wanted by /nix/store/69azqxbdnckw1hkwn2wcf9da7rbhpi8i-teamviewer-15.49.2/share/teamviewer/tv_bin/RTlib/qt/qml/QtQuick/Controls.2/Fusion/libqtquickcontrols2fusionstyleplugin.so
teamviewer> error: auto-patchelf could not satisfy dependency libQt5QuickControls2.so.5 wanted by /nix/store/69azqxbdnckw1hkwn2wcf9da7rbhpi8i-teamviewer-15.49.2/share/teamviewer/tv_bin/RTlib/qt/qml/QtQuick/Controls.2/Fusion/libqtquickcontrols2fusionstyleplugin.so
teamviewer> error: auto-patchelf could not satisfy dependency libQt5QuickTemplates2.so.5 wanted by /nix/store/69azqxbdnckw1hkwn2wcf9da7rbhpi8i-teamviewer-15.49.2/share/teamviewer/tv_bin/RTlib/qt/qml/QtQuick/Controls.2/Universal/libqtquickcontrols2universalstyleplugin.so
teamviewer> error: auto-patchelf could not satisfy dependency libQt5QuickControls2.so.5 wanted by /nix/store/69azqxbdnckw1hkwn2wcf9da7rbhpi8i-teamviewer-15.49.2/share/teamviewer/tv_bin/RTlib/qt/qml/QtQuick/Controls.2/Universal/libqtquickcontrols2universalstyleplugin.so
teamviewer> error: auto-patchelf could not satisfy dependency libQt5QuickTemplates2.so.5 wanted by /nix/store/69azqxbdnckw1hkwn2wcf9da7rbhpi8i-teamviewer-15.49.2/share/teamviewer/tv_bin/RTlib/qt/qml/QtQuick/Controls.2/Material/libqqc2materialstyleplugin.so
teamviewer> error: auto-patchelf could not satisfy dependency libQt5QuickControls2.so.5 wanted by /nix/store/69azqxbdnckw1hkwn2wcf9da7rbhpi8i-teamviewer-15.49.2/share/teamviewer/tv_bin/RTlib/qt/qml/QtQuick/Controls.2/Material/libqqc2materialstyleplugin.so
teamviewer> error: auto-patchelf could not satisfy dependency libQt5QuickTemplates2.so.5 wanted by /nix/store/69azqxbdnckw1hkwn2wcf9da7rbhpi8i-teamviewer-15.49.2/share/teamviewer/tv_bin/RTlib/qt/qml/QtQuick/Templates.2/libqtquicktemplates2plugin.so
teamviewer> auto-patchelf failed to find all the required dependencies.
teamviewer> Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
