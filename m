From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Tue, 12 Dec 2023 20:46:25 +0000
Message-ID: <273561.c1852786417@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1852786417
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In latest nixpkgs master:

```
nix why-depends .#qgis .#python3Packages.pyqt5_sip

nix/store/q0sbp8brz7j6frpkc9gs8xqyknf5wkah-qgis-3.34.1
└───/nix/store/d46yqf5f2cmjz8dm3y26hwqdqc54zkih-python3.11-pyqt5-sip-12.11.0
```
