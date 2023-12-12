From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Tue, 12 Dec 2023 20:05:28 +0000
Message-ID: <273561.c1852724540@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1852724540
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To build with `sip_4`, I had to remove `pyqt-builder` from `pythonBuildInputs` because it was dragging sip 6. Then build failed on ['QtXml/QtXmlmod.sip' could not be found](https://github.com/qgis/QGIS/issues/54184). I am now trying to build with patch mentioned in https://github.com/qgis/QGIS/issues/54184
`
