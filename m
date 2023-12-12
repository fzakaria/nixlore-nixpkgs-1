From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Tue, 12 Dec 2023 18:23:28 +0000
Message-ID: <273561.c1852579607@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1852579607
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at failed tests from #267919 , many of them fail on `not enough arguments`.

Like this one 
```
ERROR: testSimpleLineWithOffset (__main__.TestQgsFillSymbolLayers.testSimpleLineWithOffset)
test that rendering a polygon with simple line symbol with offset results in closed line
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/home/imincik/Projects/geonix/code/dev/source/tests/src/python/test_qgsfillsymbollayers.py", line 59, in testSimpleLineWithOffset
    symbol = QgsFillSymbol()
             ^^^^^^^^^^^^^^^
TypeError: QgsFillSymbol(): not enough arguments
```
