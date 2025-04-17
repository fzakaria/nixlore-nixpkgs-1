From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libsForQt5.qtwebengine.out
Date: Thu, 17 Apr 2025 10:28:44 +0000
Message-ID: <393832.c2812444974@nixpkgs.nixlore.dev>
In-Reply-To: <393832@nixpkgs.nixlore.dev>
References: <393832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393832#issuecomment-2812444974
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why, but this package takes an extremely long time to build—about 12 hours in my case.

Ouch! Was that building just qtwebengine, or did it want to rebuild other artifacts as well? Was it really the 'build' step that was so slow or was downloading the dependencies a significant part of it?
