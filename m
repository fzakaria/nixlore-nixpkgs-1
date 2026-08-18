From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Tue, 18 Aug 2026 10:52:58 +0000
Message-ID: <363068.c5327157060@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5327157060
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed that actually QT plugins can be added statically: https://doc.qt.io/qt-6/plugins-howto.html#static-plugins ;

If you mention that in the context of `desktoptheme/default/translucent/colors` then I have to upset you, that's not a Qt plugin, it just attempts to find a textual colorscheme config like https://invent.kde.org/plasma/libplasma/-/blob/master/src/desktoptheme/breeze-light/colors
