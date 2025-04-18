From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libsForQt5.qtwebengine.out
Date: Fri, 18 Apr 2025 07:44:02 +0000
Message-ID: <393832.c2814843617@nixpkgs.nixlore.dev>
In-Reply-To: <393832@nixpkgs.nixlore.dev>
References: <393832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393832#issuecomment-2814843617
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > OK, qt6.qtwebengine is also not reproducible: it suffers from [#399261](https://github.com/NixOS/nixpkgs/issues/399261), and libQt6WebEngineCore.so.6.9.0 is not reproducible, but that's a 300M shared library that diffoscope struggles with....
> 
> Thanks for digging into this — that definitely rules out the "let’s just migrate to Qt 6" shortcut 😅

Yeah - it would still be _good_ to update calamares to qt6, but it won't help much with reproduciblity (except not having to rebuild 2 versions of this beast of a library ;) )

> > They are exactly the same size, so it feels like symbol ordering differences. Let's keep this issue open for both qt5 and qt6 qtwebengine. Not sure where to go from here though.
> 
> Yeah, I'll keep an eye on this upstream too — in the meantime I'll take a look at other issues

Sounds sensible!
