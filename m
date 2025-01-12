From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Sun, 12 Jan 2025 05:51:48 +0000
Message-ID: <372614.c2585599161@nixpkgs.nixlore.dev>
In-Reply-To: <372614@nixpkgs.nixlore.dev>
References: <372614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372614#issuecomment-2585599161
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix run github:pbek/nixpkgs/feature/cura-appimage#cura-appimage --refresh

I had no issues running this on another machine (KDE Plasma) and opening a file...

> qt.qml.typeresolution.cycle: Cyclic dependency detected between "file:///nix/store/32iqlcylrd8m0vyifrjll41ni3inz4mr-cura-appimage-tools-output-5.9.0-extracted/share/cura/resources/qml/Actions.qml" and "file:///nix/store/32iqlcylrd8m0vyifrjll41ni3inz4mr-cura-appimage-tools-output-5.9.0-extracted/share/cura/resources/qml/Actions.qml"

But I also get this log output. No crash.
