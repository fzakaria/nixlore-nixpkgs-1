From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoqt: 4.2 -> 4.3
Date: Wed, 06 Mar 2024 13:52:18 +0000
Message-ID: <292845.r1919821592@nixpkgs.nixlore.dev>
In-Reply-To: <292845@nixpkgs.nixlore.dev>
References: <292845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292845#pullrequestreview-1919821592
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to run after review, I found that error message - and no app opened:

```text
[nix-shell:~/.cache/nixpkgs-review/pr-292845]$ ./results/photoqt/bin/photoqt 
2024-03-06 10:32:04.760 [W] ::::0: QQmlApplicationEngine failed to load component
2024-03-06 10:32:04.760 [W] PQMainWindow.qml::::91: qrc:/src/qml/PQMainWindow.qml:91:5: Type PQImage unavailable
2024-03-06 10:32:04.760 [W] PQImage.qml::::486: qrc:/src/qml/image/PQImage.qml:486:33: Type PQFaceTagger unavailable
2024-03-06 10:32:04.760 [W] PQFaceTagger.qml::::67: qrc:/src/qml/image/PQFaceTagger.qml:67:9: Type PQMouseArea unavailable
2024-03-06 10:32:04.760 [W] PQMouseArea.qml::::4294967295: qrc:/src/qml/elements/PQMouseArea.qml: module "gtk2" is not installed
```
