From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita GUI too small and glitchy
Date: Sat, 31 Aug 2024 01:59:02 +0000
Message-ID: <338504.c2322727355@nixpkgs.nixlore.dev>
In-Reply-To: <338504@nixpkgs.nixlore.dev>
References: <338504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338504#issuecomment-2322727355
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some relevant info here: [High DPI Displays | Qt 5.15](https://doc.qt.io/qt-5/highdpi.html).

It looks like expected that  `QT_AUTO_SCREEN_SCALE_FACTOR` need to be set to get scaling on HiDPI screens?

Note that personally I just set `QT_SCALE_FACTOR=2` globally to get proper scaling for QT programs. I think many people do something similar
