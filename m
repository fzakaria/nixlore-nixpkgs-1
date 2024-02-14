From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpdf: 4.04 -> 4.05
Date: Wed, 14 Feb 2024 21:41:21 +0000
Message-ID: <288080.c1944693160@nixpkgs.nixlore.dev>
In-Reply-To: <288080@nixpkgs.nixlore.dev>
References: <288080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288080#issuecomment-1944693160
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OfBorg does not build insecure packages and I do not have a Darwin system at hand. Do you have a trace of the error you could provide?
```
xpdf> [ 98%] Building CXX object xpdf-qt/CMakeFiles/xpdf.dir/moc_XpdfViewer.cpp.o
xpdf> In file included from /tmp/nix-build-xpdf-4.05.drv-0/source/xpdf-qt/XpdfWidgetPrint.cc:22:
xpdf> In file included from /nix/store/piyj3b701x60a8w1d8dfqrl1f2nc94nw-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
xpdf> In file included from /nix/store/piyj3b701x60a8w1d8dfqrl1f2nc94nw-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
xpdf> In file included from /nix/store/piyj3b701x60a8w1d8dfqrl1f2nc94nw-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:16:
xpdf> /nix/store/piyj3b701x60a8w1d8dfqrl1f2nc94nw-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1189:83: error: expected ','
xpdf>     kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 10.7.3 and later, include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched
```
