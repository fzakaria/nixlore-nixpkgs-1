From: "shimunn" <shimunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Sat, 11 Jan 2025 15:38:23 +0000
Message-ID: <372614.c2585305788@nixpkgs.nixlore.dev>
In-Reply-To: <372614@nixpkgs.nixlore.dev>
References: <372614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372614#issuecomment-2585305788
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't open an file: 

`nix run github:pbek/nixpkgs/feature/cura-appimage#cura-appimage --refresh`

crashes with the following terminal output, when clikcing on File -> Open file(s):

```
qt.qml.typeresolution.cycle: Cyclic dependency detected between "file:///nix/store/32iqlcylrd8m0vyifrjll41ni3inz4mr-cura-appimage-tools-output-5.9.0-extracted/share/cura/resources/qml/Actions.qml" and "file:///nix/store/32iqlcylrd8m0vyifrjll41ni3inz4mr-cura-appimage-tools-output-5.9.0-extracted/share/cura/resources/qml/Actions.qml"
```
